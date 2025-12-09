import { SolanaContext } from "./SolanaContext";
import AppContent from "./AppContent";

export default function App() {
  return (
    <SolanaContext>
      <AppContent /> {/* <--- This component is now inside the provider */}
    </SolanaContext>
  );
}
