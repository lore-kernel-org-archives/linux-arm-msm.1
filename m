Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634473;
	b=C8W8PGaT37Y4OBgS4VxUIENjK74VAbuVSPVShYKg3bOmeenIZ8LyVT92H+ZADq2qbrb9
	 vRM2Du8PcEO/SWKzXRb3OOhI/dS3GPndlmdkY1EkMUpVUvQsYZE8d9+eC5thbz+xyqWqI
	 kFo2L9gC3nlX1BiQ0q7+4YilETU2mYEGMM7kXMDGeIDh9UhdDrXP3X9zfNHQ92GKKx0EM
	 YSJqkwDNBz03wu7dftB0d9/J85uQvd7BQ26ayb96z81JxVkF9wETLjv191Yh2TBtaqCnC
	 3ylwhHd87NvZUJAop5WE23W08PJ4nee41nPaNacSkXMvXRL1LODhfX3ab5Ev5UAKsPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634473;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ltf/7XLywLcCwemFS719hxuAT9w0FKYT7jpLckVYjc=;
	b=hSdB37tuTaP2lNWD4dEVSQJ4u8sq4DuLpa6OxJVSROBfQ0Z4Ulr8mQXTgLhr1mA021qM
	 Lx+FhwgCYnZWIbh+JKWv7rNN3kS0KEQeZu33OLvjR8ioAHIcn2ufi7LRPrvRhcsw3dKuB
	 caR4F5VAC5GUqaUeKu2duqDnRUeaPP6OprihmXIUxZGdhNiDjDrZ4PVqsGDrkszLUrfIW
	 p7NNAWwn/GmoYth/36HSItv3nfABj+7oN8YqShP/xnqDfZGyA69XKuaG3RYOhAVFmLAuz
	 8GBOjHG7PNJpW6g+sAfn/tc0ZqUfKdiKBJWmhns9AZuFzAhGb5KAinGoWtDF75lQKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=j5OZaH8q;
	arc=none smtp.remote-ip=91.218.175.225
Received: from mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCB0606A324
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCB0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=j5OZaH8q
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zk/gB3kK99ZzsjSkmEEM3ybchYVvrGCdblDOTcGvN34=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634470; v=1; x=1797239270;
 b=j5OZaH8qQle+fod6gtx8Or5B4oGv0ALMKCRChgZtJOyssoln2gJt442e37vip0reti4E0rnz
 l/t+dxxuTcSwUwS3p58NbTLWLBO2p+AttVui35/owZhhQCT9GMJej7qCGExSGgzZ8NTj/Gf9BIx
 l2gNcyLHKiN7v7CqJcvfeGVPNWNvnqsycHkQN2txiaSkkOHd8YKVB7HrWeo936no90urcZAeOzp
 BB8fi8p+JdXAvD12vJUKizlLoBCbEHZ7WiVxM77aw2mHDuETpADHi9/Igz3EzsD9diJThzAbU5k
 J1cFEfrygQ8WD+YRPfpgQvPnqGi3RlCzsf7X+ji0K4x8g==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f3d0722d6f1d6f48;
	Mon, 07 Dec 2026 09:07:50 +0000
X-Mizu-Trace-ID: f3d0722d6f1d6f48
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X BWMON compatibles
Date: Mon,  7 Dec 2026 06:06:50 -0300
Message-ID: <20261207090656.158494-2-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207090656.158494-1-val@packett.cool>
References: <20261207090656.158494-1-val@packett.cool>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the SM8150/SC8180X CPU BWMON, compatible with the SDM845 one
(v4), and the LLCC BWMON, compatible with the SC7280 one (v5).

Signed-off-by: Val Packett <val@packett.cool>
---
 .../devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66d..88648fb8847c 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -37,10 +37,12 @@ properties:
               - qcom,sa8775p-cpu-bwmon
               - qcom,sc7180-cpu-bwmon
               - qcom,sc7280-cpu-bwmon
+              - qcom,sc8180x-cpu-bwmon
               - qcom,sc8280xp-cpu-bwmon
               - qcom,sdm845-cpu-bwmon
               - qcom,sm6115-cpu-bwmon
               - qcom,sm6350-llcc-bwmon
+              - qcom,sm8150-cpu-bwmon
               - qcom,sm8250-cpu-bwmon
               - qcom,sm8350-cpu-bwmon
               - qcom,sm8550-cpu-bwmon
@@ -57,9 +59,11 @@ properties:
               - qcom,qcs8300-llcc-bwmon
               - qcom,sa8775p-llcc-bwmon
               - qcom,sc7180-llcc-bwmon
+              - qcom,sc8180x-llcc-bwmon
               - qcom,sc8280xp-llcc-bwmon
               - qcom,shikra-cpu-bwmon
               - qcom,sm6350-cpu-bwmon
+              - qcom,sm8150-llcc-bwmon
               - qcom,sm8250-llcc-bwmon
               - qcom,sm8350-llcc-bwmon
               - qcom,sm8550-llcc-bwmon
-- 
2.56.1

