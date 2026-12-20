import { type FunctionComponent, useRef, useState } from "react";

const AutoResizeFrame: FunctionComponent<{ srcDoc: string }> = ({ srcDoc }) => {
  const ref = useRef<HTMLIFrameElement>(null);
  const [height, setHeight] = useState("100px");
  const onLoad = () => {
    const frameWindow = ref.current?.contentWindow;

    if (!frameWindow) {
      return;
    }

    const refreshHeight = () => {
      setHeight(`${frameWindow.document.body.scrollHeight}px`);
    };

    frameWindow.addEventListener(
      "message",
      ({ data }) => {
        if (data.type === "refreshHeight") {
          refreshHeight();
        }
      },
      false,
    );

    refreshHeight();
  };

  const id = `iframe_${Math.random().toString(36).slice(2, 9)}`;

  return (
    <iframe
      title="Rendered Bootstrap example"
      ref={ref}
      onLoad={onLoad}
      id={id}
      srcDoc={srcDoc}
      width="100%"
      height={height}
      scrolling="no"
      frameBorder="0"
      style={{
        maxWidth: "100%",
        width: "100%",
        overflow: "auto",
      }}
    ></iframe>
  );
};

export default AutoResizeFrame;
