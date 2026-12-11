
import { BrowserRouter, Routes, Route } from "react-router-dom";

import Home from "./features/dashboard/pages/Home";
import UploadNote from "./features/notes/pages/UploadNote";
import ComingSoon from "./features/ComingSoon";

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/upload" element={<UploadNote />} />
        <Route path="/saved" element={<ComingSoon />} />
        <Route path="/subjects" element={<ComingSoon />} />
        <Route path="/profile" element={<ComingSoon />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
