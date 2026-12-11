import { useNavigate } from "react-router-dom";

const ComingSoon = ({
  title = "Coming Soon",
  description = "We're working on something exciting. Stay tuned!"
}) => {
  const navigate = useNavigate();

  return (
    <div className="min-h-[70vh] flex items-center justify-center px-4">
      <div className="max-w-md w-full text-center">

        {/* Icon */}
        <span className="text-4xl">🚀</span>

        {/* Heading */}
        <h1 className="text-3xl font-bold text-on-background mb-3">
          {title}
        </h1>

        {/* Description */}
        <p className="text-on-surface-variant text-base leading-relaxed mb-6">
          {description}
        </p>

        {/* Status */}
        <span className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-primary-container text-on-primary-container text-sm font-medium mb-8">
          <span className="w-2 h-2 rounded-full bg-primary animate-pulse" />
          Under Development
        </span>

        {/* Back Button */}
        <div>
          <button
            onClick={() => navigate("/")}
            className="px-6 py-3 rounded-xl bg-primary text-on-primary font-medium hover:bg-primary-hover active:bg-primary-pressed transition-colors"
          >
            Back to Home
          </button>
        </div>

      </div>
    </div>
  );
};

export default ComingSoon;
