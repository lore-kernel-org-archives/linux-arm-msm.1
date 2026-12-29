Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528080;
	b=2VDLYape1OFjzuklLskI6XUvqiWrMTjBYGLIbTg+E8i1sb7IkD2pYlJa0r/DrEzNUVhP
	 iaAq8XrDBjxWrjZZSsCYeW2W3OiWMKrAvxoJl8btMviKwpea25w1lbnjc12HVmPEVo/c6
	 +s+iZfgjRwVYI4X/Vuc5bsTawqH0fqArM9D3VrHs18op2q3QQ+UmI8WDRmAPjuvPjHgHj
	 /ODyaEahBMf6pJxf8ftVm89H9YmP60r7ClAjhlZEtQFdFcXSuxcZ6JQqWPH06vcBpDsPi
	 ZNKVFza6GXwTN+ot/sdTw8ZgJhECrLr45cjxA0k4EqISNfqnXGO6Oaez+mrV1yUpHJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=;
	b=b0fc0x/j2NKtLcCSZooyhuC68Z2c7PGlTIlgv56oioQJfp9ug9WSwN/+wKV81fXKWt4j
	 02CivNeL3THG3BZOV9AI4EDFzbcMIiSCRufDCt5PMgJhmc0osHv3EGVHhIhs6vYU7Nzlp
	 tN7kKgPIjGOqtmvh/8p1VFzdNYTWDqzilul3U8+gWaglCX6eOrROTDT7x6HNpkYsjxGrI
	 WUnMwsNp3BK3R6TaelABLA6+S7as45ZALCm6AOXvE459TaKBClFXtOyjOYX/TP5wQXIaR
	 QwMs50O0zDUuYFrKd1ZRRgQ9kPlmXvj9Hiv2JJFirmkG03apTejffY3Ai80oU0ZBzIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bs57bOHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKY+C0Uu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DE7606A686
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DE7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bs57bOHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKY+C0Uu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mA1E1644375
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=; b=Bs57bOHB6tNIQoDn
	l840EowtAhGFRSZlDrbekI5ZDS/Kh8DCopiWvLivK0L2oawFlzjhT2VNCawtI/SP
	nc3AdilV7THrO81FDBa+/EpMG/PiMFda9UURyTvMwjW+lAT5IcqhifXmBeogv/A2
	KksuRJP6xApVUoR5tQIVpPOPcqmpSvBgVSWUcptsDvBweFK6CkQQD8Cq8d9Cs/JF
	e9vlaehYo/myifd8kUsoGmaxQCuTtIb2qXbccNnp1vanHfO20eSKKaD1NJSkv8/z
	1ERYoFt9uLBcZTGLEuZ3Y7W+GKsQQlFpL8XW9hIimya1231xFNMXWmqEximicSlz
	V1k/Yg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3s9t5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so54351745ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528079; x=1799132879; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=;
        b=HKY+C0Uuc/2kcM9It7BcsgZcph+WlwjJ6oGmciMon8eEDZ2uaql8PpxDRa5vbUtnH+
         hz6zKY66gNk7Os4/S81WM/dIPN8aDpjvKZyBdmCHYhyk39PbHs9FYZ1tQ9JeEI563Wma
         JFwpfaAzJN+0YCYd1MJqnALreiBTAh3pN+iR28kvUMczzBw/LA/AzaRprGFxKaUTKSTj
         VTjwSGFkwXYB8Tq/fT6h8ItDNZq281g4ERnvjO3zyJrCFsmJYIjQ+LZvEHDVYmU53V7Q
         I8psTzifGjqGSVIZMP1KkD5Zz/dfS1Ivoa/l5855y4jWiev8qcotn0FcCeCr9VijKY3R
         DNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528079; x=1799132879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=;
        b=xvvS1SLsbiKkhrvfV+LyP5mpz2JTXbWVs1crglY8JvJq6EY4nS2fsotn8G2HUhUvga
         3+RU7SixN69/tHvrGEk7PrVnfe9cto9H1UEYZpTY9GltejB9CbFGUyhZsmohEr5wE3jS
         84aYNt3C9vbC3voJdH+/Z1F03BLevI0piEXaHNYlP5G5M+SOr3rPidzmAWEBiG1gEC88
         YNdtltcmEYekD/4Zn1NouBOaoBy6SKU3hkWTKyZGAPIszgZy6jPajAqFacWcDW0ctqjx
         uSSwjF5KQTQLPqd/f97VGm3rEd1yeDSsGNT/63RgGggDTR1wPv5aSszmhkyQ8sJSwwq7
         Ov8Q==
X-Forwarded-Encrypted: i=1; AL+hErHYyhmV8iIoMQzVtsYrzqLsdwUxZhg62Ra+NL7vRRAUhZ/tEQ2I7u0EhaHCoAp/1tlgI7tFRn/RvaetsyLF@vger.kernel.org
X-Gm-Message-State: AB4q+uEfmU5yUeJ7V7A1CoCivuxvMexU0Ipn5guTTY+dDfkmI4CWBH6d
	UO8Zxd78bRfuX0acCIdWTSljfFCvN5crHVHYMLF6JcpiOunwDn88+ffMXGSOLc11zeEKjjgfrfx
	lz9ytMgLhEM+zzVrdEcENs1YJ/bb/KvKe/6WNisrZ8N+VRHrmpEZLswxsoiyGu0RkvVBy
X-Gm-Gg: AZFdTZeMyBdFzMEFL+o88gv1EF66/9g9ueio98PjqV+JswPXzLgXUSRktuV4bTAV/f1
	PbNAToaaFI8sgrLjwg9f8pVjsFGLWDdxTjHNuQbekPMTQK/WgdPg+AdgLBJsnUSn4psNrtCaNHC
	XpZchYTX5yvNPO4WnTc1ClE9lrRMGZZ5vj6pB0+QlKh1dLXNz/zJHzEdCKVVSxlhvAtpA472q3N
	jHmPqWKdJSU1igvupKp4n46vlPSVOiEYPee4/fGSf118PLq2kteYKZ3SEDosUHKu5OeQL/3Zf1j
	voGlhAquboOx80839MsURgjcpbtMKBe1oS3+2aKlZFi+0m2jMTWo094Pp6LeHvuQqkUHB9RZsXl
	u4NliT+xCHtlFpZWhwYt23NdqFk0fR5ZywajVXqQUtrvvTcpx1IiDJQMLZmBO9uXycmDOhO8bZX
	XFONahCAl5xXh5QxAf
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr16971889a91.11.1798528079059;
        Mon, 28 Dec 2026 23:07:59 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr16971868a91.11.1798528078539;
        Mon, 28 Dec 2026 23:07:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:20 +0530
Subject: [PATCH RFC v2 2/6] arm64: dts: qcom: kaanapali: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-2-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX9Vp6bYTY8NON
 gvkbz8F8TI4bQiTmoOFIyOohtg8+wqArOCEeCfd0wSUHfgZqfRPxIqiAhfVn1Zevh2OFlNgCYVv
 79g64koMOYDfJ7qcqVpqfqU5BozWCRY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX1ZMi4gugsAoK
 z6yNMuEMyHS41f86FL4tmF94e6mx6O0yXrntml967wRTwtbG1DRTKnwKu8LsrSQHQzTmmGatqNJ
 3epboOkXhTYFDC4AdE86lKiHxmy0YFfVULwBCLUkByTNimWTzujgHKOu0rIXWaEIEEraDZ8/pE8
 L6J7m/ZeYr3pUOIx3ALSZSBOANPl74XxaoAPOBJmeBSMC99HaGS5Usnb7OxAf+Ua984+J9PprRl
 2+FuK1VnQBB1qpgVqWOl7/Z+PafFjsSYbyf+pvlr6JJpSCI64nsSmQujG0rrRrWMtoi0ABJAW35
 RVZCFfXWYwv+DShRCKedShzOVuw5yDAkdZWOomzubaCFvh3Q64wynXV2SvLVuhE7aLkP1XtSlUG
 DKdcoxqfX233qcvQ05yPRoTRD++d59tFHzPqNAYGelbugo8Naq31CcEQvP+z0ZSf4ZQnpCGHWPM
 LhAxaUxLtUu34sMrBNQ==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b335c4f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=LuJnE4Rh8a4KzJDJugEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: W8mGEMDKDIKN0MtvmZsLMMzj0eHOpslp
X-Proofpoint-ORIG-GUID: W8mGEMDKDIKN0MtvmZsLMMzj0eHOpslp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on Kaanapali-mtp.

The firmware-owned diagnostic buffer is 12 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..7e7f337d67d9 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -6800,7 +6800,7 @@ tpdm_ipa_out: endpoint {
 		};
 
 		sram@14680000 {
-			compatible = "qcom,kaanapali-imem", "mmio-sram";
+			compatible = "qcom,kaanapali-imem", "mmio-sram", "simple-mfd";
 			reg = <0x0 0x14680000 0x0 0x1000>;
 			ranges = <0x0 0x0 0x14680000 0x1000>;
 
@@ -6813,6 +6813,12 @@ minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};
 
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x3000>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.34.1

