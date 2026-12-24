Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108800;
	b=LUkKep+DYGbo0GnA3JbJV29uWfAK9Z93eK8ADqSb20eD/H77AU1Lr5dn0TpXwspTHP+V
	 VlRHmoqyiLlaa4SjkAfaelzRTLdNtuIVRwmM51aDI6WkBJBhdDhLhd69K04hbQrvCNTgd
	 al4HaPWx+sisy+mp9b3Ie5bPD/7RC5yNF1Inunl7pbmNJa5ls45gsip6OwXK7mwlFxK0P
	 WZKG2HEK/5kazNtK9GAuRs4Pt9WA+atnKo8cY9+VIGsXEoKfllN4hyKaq9yf0iMTcs2dF
	 nxp3mzo+bHOVlhDsoRRbQ7ZulLbPAaR7I8nrFqX6iaboFSwauG08CBdXLGkKWBwB5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3hOXdLruWYNXFZL+UBWNLwEsf0bEljr3+8oCXNNFHAk=;
	b=4OFPcch9ByUVA+fiAw0SSVz1Rigkiy3eWwfbimNRxYNLQyLlwKVY3DpssM0DWbCrtIsL
	 kYtvkN1LjFCVwtwcc2NGHhaqas6OWEBRA3QzNHCxi5OnmhVfAVxCyBKGpW8DF5/agUEHv
	 cIm+1mPU7O/vo1DbdbpVLyan8Y7tE6pxXeQ8UGPonnGyLjU5dQ2sPzVCE+K+vlX/yXYWw
	 x0R/BN3wYWfKRpKM80mVXw9SCYgho2lyAM+DlqTSxdTZxSfHtg0fz9qam1kiv+w+DHr22
	 8qowvONjFS7IysYPh2F/X7WQPo3VlnMKDGP+2iejGsWX2o53+BTHbr5KIj7wdQ/x+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjs9REkz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaTB4d1G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73CB606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjs9REkz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaTB4d1G
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93XKX1951101
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3hOXdLruWYNXFZL+UBWNLw
	Esf0bEljr3+8oCXNNFHAk=; b=mjs9REkzMCpK+Ozh7OAsibbSO1pe6R/rUPsrUm
	CQpkzNwsYbXjd0nWKKGs3kd7THjV2wL2xhEPehhOY2pTtHMkMlAEnoQuP6zTf0Gk
	UTwIEJ2I7LReRB6B30rZ7aZAHcSzHO++3yZCwIGS5Dzuqg1jssRIGNJRQOnySbGr
	3ke7jeCTmvIZMCXSQIzOC6PdkSRegfV6xXGTRzIYFs2Kudvxs9aqmSWOYyfQsb/M
	IyNnF9K5+UrHWG6DS3cUzLDGY83+HP1UMwc9EAH2WJk96TXZYJsb0YBZPOk2ATDV
	DYldynUjQXjGojf5JSzeibiLy/HdeEA7ZAv3txAzMPPMealQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9spd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:39:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7720c6979so36268155ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798108798; x=1798713598; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3hOXdLruWYNXFZL+UBWNLwEsf0bEljr3+8oCXNNFHAk=;
        b=EaTB4d1GKHrhzwt+aduWiPZiUrfZOLiKYjkaDUaI4XDx5quYIndl295wwXUFidUc6y
         TxxWdQyB9USZ3wl0w7LeN1bUliCu+ZKVquz3tCprsf8ho51KCucJQaOFn0R596Q97m18
         e1dTKeaw2DI7SP+TvKM55wzrcEw8KYzPqC0I9Pk9kVwz16qKp7O4w/Tn61hjPblzNOIe
         EdzO6fEsk9sm49+ZDdCPWZH4GSX8U1eSCda0H2QzOhUqgy0U+QtMHIBRz38gYmDZ55lo
         V0nb3TDNmfBPodxgDeHxNvoatNXxiwLKODEre+EfCHqUKoKiN0FI96iTag2uVQvZqs6g
         mgdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108798; x=1798713598;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3hOXdLruWYNXFZL+UBWNLwEsf0bEljr3+8oCXNNFHAk=;
        b=eI5kDq2rUI6Bm5ehkAmtHHrPVYtS4/K3ve1PyIs5mdmbOGPuWw98uL/MVzQHDeblfN
         T/+lqBkktKiadKKarvJbEzUTN15j821kMUjuUQFSXYSOvKFXhykzvvB4OB2QhcJE8YNq
         nOSeaE4C71/Fg/7IX6uMoEWf5KrYWtNk5V/Iw9RlpcaAEvg8kqH+4cOS4RSbRDFSggvj
         XWaGzmvdR0Ql09JrTt4+L8WpoKWAIaUfSJ1ekhA4uBZ3Wp2SpjkFxY9ndKPRVOnGOQPp
         JIG+MXOHaSDzjgtVnEpqdvh0T1tU9ICUjw4IgmO6oNhdN/Cmi94WH5pGeWsBQVoIech6
         YJCg==
X-Gm-Message-State: AB4q+uGT/abyKy8h2DESRplvkAUtfq58DJJBEJEk7p9v5+eKC49koS2S
	6khmpQNFzjtR4WdLbjvEMpt+nY8r6mBqJ82EjnP2Oy3KteRHhlNCV0cLIkkHeATFPGeR9rYPg8X
	j01kuF9AclFEGRnqYXMcUdiZKOPphRVcb1gP3pXW8V6xU4qYPv4M0/ZfyGZ24uvfWleZQEtyI4o
	Hy
X-Gm-Gg: AZFdTZeE3H1NWVcI+CvFRuG8FfEyu1RUBxrk5POJ54yQa+vlt95SShNXz5P8HmosxLF
	cs9vdcxklZ84ynC4qCZtEBBivdOA9ClAukjLSzOgxqepy2rVNTVgSOMGbzeWsc0Osi724/U4UT7
	0ZLWIVJ+tA777MQSJDUopNN3q+ttGJh+5izLoXt/hPbSzB2X33YUb/LsrQZ8/ZqCjwgeEX4CIKp
	4LmQ+EL1+qvjxNrHHQsWlN7kbdps2x2B6ptjw3JSsTgs0EJ2GtZe4xGxpQ/yn0hrVPMVCz+Y5CZ
	LP7UmD879saaWTFw5Pp7OvgsJbxBkCRag3B1pm76jZl3l2yAEjoIzw65gks1aHllFLpjdYkmTWt
	18m5kQfihb3ljHbZguP3ZP7JvC9JpY2VzS5YPxEFZRJi5svy01BbYOsg9SyqrdnhubvtM9apH0D
	38rgKMn9281L/9Yw==
X-Received: by 2002:a17:902:d54a:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f7721486f6mr74300815ad.41.1798108798233;
        Thu, 24 Dec 2026 02:39:58 -0800 (PST)
X-Received: by 2002:a17:902:d54a:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f7721486f6mr74300525ad.41.1798108797726;
        Thu, 24 Dec 2026 02:39:57 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19e008sm115544605ad.4.2026.12.24.02.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:39:57 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:09:48 +0530
Subject: [PATCH v3] arm64: dts: qcom: shikra: Raise CPU critical trips
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHP2LGsC/33NSw6CMBCA4auQri1py7OuvIcxpK1FJgrFDjYaw
 t0tLFwRN5P8k8w3M0HrwSI5JjPxNgCCG2Jkh4SYTg03S+EamwgmSiZFTrGDu1eN8TA1k4eRVop
 zrXVZ6oqTeDZ628J7I8+X2B3g5Pxn+xD4uv2DBU45rTJm8rpVUtb25BDT50s9jOv7NA6ymkH8H
 M5EseOI1ZE2F9JomRVsx1mW5Qvl9vJM/wAAAA==
X-Change-ID: 20260924-shikra_crit_trip-7a11bbb66b71
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798108794; l=3010;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=rBE94OThzY78nwvgO3kKfhdoJHgi8pp+64s2k0xHARo=;
 b=x3Ap0I0KgZI+3PYDSHND6OfKXJvR/26ZN0t1Pz75in/D982xlrlGf5/wR+76RtUqq04TEoppI
 udiKzAqT4rACMd4ZWC2d6U340dxBrRzFSW1A7/3HSXY9SvebnVlXnc3
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-ORIG-GUID: DiNbwL9qZVw2HRzxx70tjeehwkktEmAI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MiBTYWx0ZWRfX2EptWzetotpr
 7BEUxLKBStIGJnr4eQxLVX8pJBWEbZeAIf4uV582ZAZcyKKAaDFBwD2GB1Aj02KgLEMEFQjP09o
 mwPCbOJRmZ7wRegJiYraiNYC94V1E85VgtNKXsNIloLGerj9rSvDRBKh02aA2Z+fph7AfkLbJcK
 wELW4TI2kQrrTb1wPyL4iUetVv/ZSrt7h0uhR15SzNZUQVBvvSiV9BspDsHp0rwu7DjHhRt8znX
 YGNnByx4RDwlId3aLdL2ZIi4/+ypP+l36NzGNo289H3+7eo8lYRfXBJrKlMwnrTgJonA5fZEKrr
 iY3cjBRX7Gq7rnVxHGmBrSbOZQ+vnb8sgwvH/3RuTL5P9NMmb5DX7KyfSsKPjc7k6BAmnGNB+pC
 G+2P/cjV/4Ur+mkKav6EmPZ8B0q9dSjcrw+L0aXfpZZ3jgFQ5bnXwlTtLEKv8bDCeXJTSlw7su4
 aTm9n01xJpEj90WeV/Q==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cf67e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rJJ1z-KKLo-_5Ja96uoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MiBTYWx0ZWRfX8bUkyewLg1ia
 rkEb3SX+JVbgGORBo8QnuRP1bn3sb8ekbOgH7ZyHhGuYv8gVJaNcpAwiwCMPxTk+TxGqbFJ0Wys
 uFcuG3//MxVK0NdQ7Qwsywn/7RnK1qE=
X-Proofpoint-GUID: DiNbwL9qZVw2HRzxx70tjeehwkktEmAI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240042

Shikra CPU thermal protection is split across firmware, Linux and
hardware. Firmware owns the CPU and CPUSS mitigation steps at 115 C and
117 C, while hardware shutdown remains the last-resort cutoff at 120 C.

The platform thermal design leaves Linux as the graceful software shutdown
path at 118 C. Keeping the CPU and CPUSS critical trips at 115 C makes
Linux treat the first firmware mitigation point as fatal and can shut the
system down before firmware completes its mitigation sequence.

Move the CPU and CPUSS critical trips to the 118 C Linux shutdown
threshold so firmware mitigation can run first while Linux still shuts
down before the hardware cutoff.

Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
Changes in v3:
- Rework the commit message to describe the firmware, Linux and hardware
  thermal mitigation roles. (Bjorn)
- Link to v2: https://lore.kernel.org/r/20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com

Changes in v2:
- Move critical support at 118. (Abel)
- Link to v1: https://lore.kernel.org/r/20260924-shikra_crit_trip-v1-1-730c48fa998e@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..959ecee8f8a7 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -4479,7 +4479,7 @@ trip-point0 {
 				};
 
 				cpu00-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4497,7 +4497,7 @@ trip-point0 {
 				};
 
 				cpu01-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4515,7 +4515,7 @@ trip-point0 {
 				};
 
 				cpu10-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4533,7 +4533,7 @@ trip-point0 {
 				};
 
 				cpu11-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4551,7 +4551,7 @@ trip-point0 {
 				};
 
 				cpuss0-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4751,7 +4751,7 @@ trip-point0 {
 				};
 
 				cpu02-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4769,7 +4769,7 @@ trip-point0 {
 				};
 
 				cpuss1-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260924-shikra_crit_trip-7a11bbb66b71

Best regards,
-- 
Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

