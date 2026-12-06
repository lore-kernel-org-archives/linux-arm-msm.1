Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558219;
	b=vS3tixRKQ0QczmJCoxoJVWGgMNLxYTcQZH7G1AmdUXB+QKLMDf7p89rtWZuFpXqxx2qC
	 j7QQ5tC+CJgnWzNEfaB4FFdE3PNeulJAHAYzAWjgUyN0Vt84PVFEiUUovDXHKdrh98F4t
	 5VO6NuiAox1jDSJzx8klyCrPJET6dgV7vsVzefl0oaNmXSx6mfEbsh8STryP079zna9Sf
	 ggPRAw4Qp8BOnx/XJWbr6FPERubYHe5Kzu3xZebG5/xxoKVEeJ5V/4tDiJ5mHCeJRIx5N
	 Q0LRqM6pBZFAG0aB5KwRQkyM2m/Rt0sEHzLk6iTmpOWg1nRBsxP/Pffuq4w3EcnOGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
	b=OH3XAm4nxvisxHMYwF3bSJJZzeVnzzmDOsP8VT3rGbpdiqG2OtT6T6BtjMmHcwTc7AMq
	 UW2wC4/D8FAl7WXQmB06gYW/65xdS/wvuGtxd32opxQVQEw3KVyE7GEtefF5TF/SWr3c8
	 nlHm0UhbFIiptLpNUBIaI0CLI0NJD+Qz+czofIjCiXQr1qJvRQmvjIWBHIap889PG72eM
	 5cLzGjlUGwvy4LSKPdcLhUenEJGr40KjgjOhKsI+RG0PBRcK80OLvIacu0IvsaI92Shk3
	 zpTdFztuMYz3BDl5VzjWRUJauf1/LF6BmOUI6hKhOW9DPlOtREFHRLepAssEMrI4/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E166606A68D
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E166606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALJka3529648
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=; b=IdynGLZ27yc2Yrdk
	ybMkN+Ce6tp0/xMyKY5u/bDXxOzx4pwL+Q3+hUPw+DQw5srw+1aNgeJgPGhoOf5L
	ZGQ9oZNBfDFhlD6UDMftdOg2jhrgpt5NUP8iXsjAF2pNIPatmiPN0dnwNiqIx0KZ
	K9tDu/7CgW6BiAc65kxIt/P7yhbJnuaGEBMdGDqIuf0nF/Hcc70hjmMS5yUsZ96b
	GMd3A2i1a0ira7r8hmSdZKb1FkTze6QMEld6Xl4deUtsCcqnSfpe1YhwEeSAQBTm
	uIgISoq4WAtJ8Vl4eLjm1e+oF/10gDNJ1eoLifwJQ9OSrs5hsXPyvj8hdFfSn9FY
	kN7x8Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8bek4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:56:57 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so6941597eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558217; x=1797163017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=Q5tkaXRj4XYGi2mcb1GG+L8UPLnV8573MFy24mJAdsLhyB77tAZFmnM0+JaMpe4+72
         VUjYbLi7xn8tJV8yu/BH6u8DbfEKVWRad6XnMgLLB1XsV3WSdjUlB0dBYQC7CIYAtnqX
         j0764G1UWhq3cVRN2Dn6b2MH921fS85J1f8UKYIaO0Rgqqsv+web6l/ruyULUpTcBA4H
         sCOa8obFxTZZAq5UJbhy+92b4s/s210IAk7T18M+JeN6OHhssE2BrSLO3jBV3IzysyoG
         GuC3UYoaoHqnDXUjIa5xkoLt9IXbsbojtT+MTACypccELj0ZfQ2nKiWrOqZmn6jjlXly
         716w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558217; x=1797163017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=2TnkoJcThak6RqN8fZMP5KU2KN9oDDuwi0BeI7dy1RcyWem+Agv3MemKecKr+znPXW
         QuRwFFK5qvUdDsv+t1ZUPFARP5b/RBkxE2BAE16CL8Ktg0u3F8MAEpEMKXYvhG/bRU0X
         jqbkeOODKWQKoHQaNq6mk9/TcSbFVurIbl4Jr4nLji2tp1CpRAnGEEp0BA4EegYeAs71
         E1vwPS5hVhz60nSfYGRu5BfLfdvIeehocWhem1jfht/iRiYp8nULCwVe4z3Htfpo5KZ1
         OGiU4ewJqhtu0SDN6iw5H/U+/UBiNaD6WYw0gCFMVQz9QhMyBfdmIC6gXtEIWi1Xedid
         mFFg==
X-Gm-Message-State: AB4q+uEJKTdwDoKWd7GuY3F4ZeMwUFR/luyb8e+NuA47uHFEGiuhkIQO
	VA2QGDc9DANe5g5yCf4fbxiM18QkCAivj/LoPnLvt/TxLnjV0hikVl90YTuVcNogjZdOgHo3V4G
	YBI+QhTezKXrmOQsK0hDTJefqQT5sQz7XtzqNXuFHdTmqeKeHfJ+WJNJa0tuO34Cv82Xx
X-Gm-Gg: AZFdTZd1zQMtEiS0P1wTg92FCjQUDDWSojQGJFcey0O0RvQfKqYTsdA/g5/WTyKN+XD
	Fzreq1j5Iwj4JtwLANLH8eTiFJ93oUEsnEGWVA+w8fGS/dqdv5loMYU/9zhNswWyMGy3CED/teX
	8QlpAFvwmnUn07UJXu0Jg9GsApZ+ASrNJHNlBCyynLoa/5oPwgdeATX8BjMnJEocjfW3dewnt2G
	Ghzp32P8ObIRwmOcS/Xxt7UEHnUKQhRcvskMrzA1Ja4kbIIDb8qBkKP+SQrv8/vuxBFZ8FKpAZQ
	6I1CetqHMTGM+8xSH37W35gZ227pfZbs2+uLOdI56mVg2sfajn/yc7lY2T4TsLC+INIhSleg4DA
	8IccsjwL8tM0sQEPotn4OFVzy2RD59CeZcGRkmIjQe6zDyQvD1bEbs47W4QMRb9xQ9RnEzQjbQf
	9BdQ+FoWgP
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156557eec.29.1796558216903;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156531eec.29.1796558216337;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:55 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: glymur: Enable SPEL powercap
 driver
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-3-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=1092;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DlzT47e3azpElguApNCkETjqPgaiy2OeUfKYRqqhdrs=;
 b=Eh6tu1YGWBqKp+K6UU2YX7pmplDPA6S9IKurPHEAGY9mVc7IPhrJs8rktiDi5uPSL0r2O+K5s
 KsFhRf1NVmMCCuRBA7FA9Vq9ibxnVBOZLsE67n36QPKsaPZBcJZS3kb
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX4S0FQjiCObv7
 S/83TvqFMNVWphtbpN8Hpkn6MJ5mYShwOYkcRj2hWqr6epgFCt4sZSVHiiaRejV7Js33RrQ75/R
 hZl8BRJcyoNSwwllWvPFtfM5SDdJlso=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX4/+z51k6H0DN
 OKFwbpmPBHFt/HMppVwYyyooLufUlepDddTqI1B3Ez5QhFYA7p2scs+hfI19jyeFrai0KkkHKrS
 72usFzjHRqEW3ttL1Qy9hMRqVVh5RqO8XqpOyYVHCnPS4t8ISdTQ9gL/6TPVdzX0LYa7q4Yh9lR
 OCUc+n49lR0Me5LWbaxPK0Ejc4kVKyOzkuB4deftGSNrgHUgKEzyCQ5EPI1vz5j6eT+zwD2aAMv
 dcUIUcHeEjcMUqLPyig1/WfRrj20x9B1v20NIG5fOeTFYJV1tfyWK7Ln5Q9zHkMYIwxqvb9CqU2
 ZV3YP3H22DbrvwAfteH4twyQ/3svtVzDICxLXK5HuLfJGtLbaKXfMD281wZWNnh7XPv0JUhmdJu
 PZiK+SQ3i/7yOyvfNu9pxn3qQ83wojKuQUKh0Dn5o59NszsB4p7lbESrXJIkPcYaNk0if/Eoy+0
 RPkJn78akKyQRjlssaA==
X-Proofpoint-GUID: orZ8DLqHUmnwEPPGT4ku8p5aU0iKdcHA
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b154d89 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: orZ8DLqHUmnwEPPGT4ku8p5aU0iKdcHA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

