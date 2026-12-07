Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633497;
	b=MJ6kQ3pdVmpcCuxSk+YBbT6v3bXkv9kmccZ78vhz4jSjK7wHgRLNPLQdmdQFZOrptH4A
	 1lZ6ombWYjdht2HAL5DqTENPrll4hKR7TGWWirSd4+UCpYDwRV5YG0GDu2RbbQFB2Ua/6
	 dF1pvgqVRxqefhKqkPu2fITYEpVY6bH/FzWoYD1rHj2QgeRnkR0lz/Mp2qz19bg4tvzu3
	 v6gf9PZ967Sbiwd0nvePwrNkW2twF9jKmhHzQkGHpbIoQJdYU0kx+/j5vsgpMaKcb06pd
	 0YWR9/9GFdG1iYrVcQenRcDX8JLRBqIjmMEpq/v+jdwxd2tV3i0nvuo1/t78hBiVykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633497;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=782mm+HZSwAk1LEyNIgyhCAgumVx2E+e8HXNZ5tm+FM=;
	b=UCiaUvtzgZrhHFuZISi0kN938NG7Rao3UJZ/z55ftyk7IUbDiNbgdnbc4s0nCmM/S48X
	 OsdYlIFrSc0Ais67CEw9Ne3AULdSrQB94sYQQH+mhLeXiEGLYCU4CRYnME3dK6Fzez6UO
	 nsUppiIB/Ozdt4OfjpOFCgM0tIo0VDo/fQJFOpwRXMT5a0DnaeQjYUJbX0zpFOq8UQqes
	 DIAejkwzt7lBDBYmQL5WWMi4oN8mp9T/LjYwHjFuxWZ0TJ85bRiOx+yxXBqEdZEBmLH9F
	 RgEa/5Ve0UxM7FB/y+GHrVOsCpqgtfa3aoL5VtgIlNyWA7dSKYuHvT7MkQrkm/82STg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=cy8ykpV3;
	arc=none smtp.remote-ip=95.215.58.211
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2E8606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=cy8ykpV3
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8VN2jossKUIvBcHtxw66iaTyr3hC9TxOAZ2hyx15UfA=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633495; v=1; x=1797238295;
 b=cy8ykpV3HXAatpX5l8gjsoFyhQ+lyOmkjTtYmLghzN+ldphRBwtqTXKCCKsu4BOZr9efzu74
 67YDwwPUJcUsdswF6wmQ7MFWBAarv/A6hDcY1cKo3V0yshIM4XXARH5toy8runMpe8bDoGeHF/w
 XE/+5MNuxeDcXi0+eKY5IdMs0JpsK0mNidLPBAxo4eVFhU4w5llqL6yVQyjlOndqCeaunUzVsiN
 Rd4UgFT7Z9Wh7oxfz+NoNZ4Otp/9B1rY+3fdYlpTfvnLwjuxUHVtbUSHyC3ZaCIfqSL1/DpcKfO
 vA6mj4TOx0wa+yvyvi89sBwMbhNQSZgaZWgj/Sg26Qsnw==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d04a1d27ab218487;
	Mon, 07 Dec 2026 08:51:34 +0000
X-Mizu-Trace-ID: d04a1d27ab218487
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: describe SCM download mode register
Date: Mon,  7 Dec 2026 05:50:37 -0300
Message-ID: <20261207085040.152124-2-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207085040.152124-1-val@packett.cool>
References: <20261207085040.152124-1-val@packett.cool>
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

The SC8180X SCM node did not describe the TCSR download-mode register.
Without it, the SCM driver falls back to a firmware call and the
mode cookie may remain set across a warm reset.

Describe the TCSR window and point qcom,dload-mode at offset 0x13000,
matching the layout used by the similar SM8150 SoC since commit
ab6a07a8de6f ("arm64: dts: qcom: sm8150: describe download mode register").

Signed-off-by: Val Packett <val@packett.cool>
---

I never had the reboot-to-crashdump issue on Surface Pro X so I might just
be cargo-culting things here but this seems potentially more correct and
doesn't harm anything (remoteprocs work etc.)

BTW: sc8280xp also describes a crypto interconnect for SCM. I don't seem to
be having any issues without it?? but would that also be correct here?

Thanks,
~val

---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index 45d09d658d8d..66d6ca01fa25 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -526,6 +526,7 @@ opp-3148800000 {
 	firmware {
 		scm: scm {
 			compatible = "qcom,scm-sc8180x", "qcom,scm";
+			qcom,dload-mode = <&tcsr 0x13000>;
 		};
 	};
 
@@ -2282,6 +2283,11 @@ tcsr_mutex: hwlock@1f40000 {
 			#hwlock-cells = <1>;
 		};
 
+		tcsr: syscon@1fc0000 {
+			compatible = "qcom,sc8180x-tcsr", "syscon";
+			reg = <0x0 0x01fc0000 0x0 0x30000>;
+		};
+
 		remoteproc_slpi: remoteproc@2400000 {
 			compatible = "qcom,sc8180x-slpi-pas";
 			reg = <0x0 0x02400000 0x0 0x4040>;
-- 
2.56.1

