Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129967;
	b=f/3uXt/kOtr1A6USm5t+Jpg6T8eZj4ezW9W/2oKR/dDEVsRunClpDHehB6E65FJ4UKXI
	 YmxvsxJMlpqUmzPbqTL9Dl4OZG9NGqDwSUxssiemGUUaex/1O4d05dwgFt6c+hA+g36Tj
	 9RnTjuMwPkURKXKVjlJRMZY2NF3y+E2c9L+y6U7WJ86XSOKfBhl3pjqmqzS/ALGOnYAHc
	 MxDER9g1gfug3gVSRrQDn7LYM/vro21f/HjBw2AV7C+wIgi+5ubbWffLGkQCome/qWpQ5
	 LKdFOxReCO4Ns4OXYVkWbMK+VAxuaC6JoSMhdrTJWXQ5NjhTzWVg/NIJSDdnyvSmXDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
	b=fJwhUfFSfPKpD+iOEa3NpUnCYGkk5Nmc1tdamGFS26IEDrdXDqtu8a866Mra8mU2Rj/k
	 qOjpaCR1sZJdeQ01C0krbG9ICnXZQODDNJiD5gDYOZcXCpAM7Zyla60lv1Uv+LIKg/tLf
	 SLZTa6M2nNHLk8X2o9UPWZJGXfpMFssiwlm288SN6+0u35rHvFIrXRRGrTcSlOE6azmJ6
	 V/VFzUJ7lUIaOkApuZNU1xdKSJlaxklCby9Sp0RnHHD3YPYcKNe/IT5qR1TJruK3pR7n1
	 6+o3YUGu/Mc5MwZapUxFurSKiaG+ibVie0/57jkmJKS523J/ZrQWyMMN8a0L7HDeehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDGeOKwa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kh0AjucK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669CD606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDGeOKwa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kh0AjucK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQX7W1484008
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=; b=XDGeOKwaPejoc1F9
	RlWPd6jRsOrRhMTOaAJo7ZoWv8ba9E1Z8mkpkjXgcDvmYCSQgsa4pRys+Tl2GIZA
	xKSxps1dWoZmSRjbjOdoaAOZhyUIzZxTDE78AeH3smDY7T1H/GPsIbbVmo4X0vSm
	6OLWegwBjkjSv8OzDropRiTwzEmz6zbysL2Z7Gg0KlT3VmDJ4+kIxtm1KlbzW/NC
	EuvdLKym10DmpJmuy5ubsWW/9XIvFkSg1/kPgBwj8NIZ07uWouPxneCbiabwgV8/
	BPSM+LaIrZ9FzJqbfEvfdQnE/hQ1znmxa/QIM8W0MYWFIhPMGiTN4eo32Yhk23r6
	Lh2Xig==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4sx27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:59:26 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a064f294cbso9171030b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129965; x=1796734765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
        b=kh0AjucKOX5DBtPw1y2/f+Xs9taf/RIA2TMftWF19OINKnUv3AlIB/REdkOz0pN2w5
         wEDbXBzUyhcYpjOkkFIWi9rtql5cjm+28/VIOlPg6QDLj39ANqc5H9FkBg15Kz3Dyppf
         9fomAmHtaSKB8yMMiiTeFPwHAFgfoAS+rJ6ejnTCcekWWwHvzrn/I1VAFD9lZycCoIku
         pNZegnj5V2vmf4hdlYbVv8oICpdxtbE3sLRRB6sL3JoBqd5b1JqMfbCKum1c0NB3o0R7
         SpbPv78IHSHw4kEoO/CslkF6oYhNXNUGJ7kKTCtqqmia26NoBdhDL+vI6PX0N83KY5Wc
         3OdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129965; x=1796734765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
        b=ErlZeMRUU+PuE85JmxeM3sdOKIh3zgtD16qiQM5QJNupQqAiUowNbbk56xNLShFmsC
         dGIsGao2KiSbUdtI969M15Fq/kj1L1bIlAK+1/y97jDB00DbjmyML76zoAahonv2sYCp
         i713hNjHEPnkePFucm20FP6npxnIfT5XEDTkkUDyCCC1AhFGwp4lbqqGNHOMCACZGtEx
         4hKCwpH6MV6wu03lWAum4WPaIDbJEh5/mYU5K9WOBQjDxAXx3EpZPdFYPtuijzPHlTen
         VAfFZKXSoHUcFnn2kOXMc7IqLRURt7G5sPnHqfCCBzoD2EAEiorE+QBPl3awCdobSnkW
         kW/w==
X-Gm-Message-State: APuU4Z8ADNn1Kw+kcGtZXiNTKx1OtNSd9h2u5qJcMSfHWOocQfs9FQXl
	O54BX21biHS5ks/WpLWCv/qBNqeS9wGbO71Cbbd+zOnZwWZt895hCQfpLoRCmtLrQRDeU+xCAX2
	PslfxxO283iF4hjNj95O6NK5II+FTfPCVo3iO3k+aXkvyDFyo2JchaQlvwSa+wQeGKxl4
X-Gm-Gg: AZFdTZeEE4urDQ/pnxPYUo76hp3hYwoWUJhSLVoJSpEs10BvOBGXu0DoRuBdJy41P1f
	49Fq07iPb/H2XEbdKz4kFI3xdrhyfy67hXdWb9TiTz6T0Nwr5dfsiyEFVHXyRsfwOIX6HekiLz4
	UsVQBsJ0m+LtleKJhjFW4ctsHGj6ZNMLvIlWrpa6MNmRXTCKpX97TvAA6pwSzvwEuWIOTHgAUeq
	s4fC0kIl+W+MioQpdaZB8HezlasgVls2TxT9Le+ukKwDksrdag5pZLuAdpjEFkRvSvwRjjv/+rd
	NnTAPCZ96s+TldfqO8HgOxJMAx7xP81inMeUMaQbOxLpWgsPY1HI1l4mLsSTia9LcEWtKxb/5kd
	FaV/BAFObjZLqFmc/V3F0mcJ0c1jzmp4wKnTCVyuuJsaQ0mWM/S2YaFoz+7Yx19UHneVZG8ZkTq
	PAyO/E
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr36298276b3a.14.1796129965355;
        Tue, 01 Dec 2026 04:59:25 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr36298255b3a.14.1796129964881;
        Tue, 01 Dec 2026 04:59:24 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:24 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:28:57 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable iris video codec
 node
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
Message-Id: <20261201-nord-iris-dts-v3-3-70f2111338b8@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=960;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=pHs2EXt3Ly7kxB/mmRHMk/SqMUVWrt28kbSeWVTkUgI=;
 b=EFtdcr5GY7E0o1RPm35sMrk4FHnEN2v117hNtnQhINXTCe7crdJb/mfPyZ9WYHzLTrimYf3Mv
 LDCiG6HcsK9BBzoca6dPyUkSFA93xR3z0bUZGKiKQYvrlx95NxO0Oxm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX3hORmOmTOCVY
 oGlMlu2GH/q8v//h2kzEGD3Kz/t0L7h5/O8dJnpd49Fyd+KoKAds4ZQOwNR7sUBEf6YxWApkCXY
 bqSI1+5GIbmz9Kp6feetnNMlA6Y78ePE5AW1Ek5e+/DA1s0TWTWJndojkc+I2KLqzJuW3ACfpld
 NnDmiqtWgw1a4p+Ut/0p9bDHSxdzNREPqAtz8Uk7naABftoU0rnHd7XabVwnQFLDjNZFcfddolX
 LXmuytOZZyxYakS8SmrTfUnRxTXU1sVnJW8JLYBuMZIzjfl+cJtVRHhakaLjePkTcscaIFM/VAI
 1OA3vodWDEkqO45pB0JW/M6No32l5AasURoeBSmdPuTGUcY5o5I+SSiNdH2lAx3nlkLXHvHVGFw
 ovfLwqhaS9lsn9KbssRE3Z+VOn5GtQKR+KP1sMCzkf51W9ERv5ZBYFssQa9V9PT3xv+v/rKRDdM
 9+nzIBV/sCeOkWldQMw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ec4ae cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=HtMBSpEu5xi8YlTHYloA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXwZKIV+0IvDlL
 ecizZWlUAfrgo2ZbVdqhldcRffbNqLzK6wwxVludVeBlmDoWKbA0NdpafG+i4CqBQRfQRvefUDF
 1YgXyAYn1SOiSuDnqPMR7MrfcYVRcLE=
X-Proofpoint-GUID: bKL84uyzgby0sUWppXe7_KwWOYewYHVu
X-Proofpoint-ORIG-GUID: bKL84uyzgby0sUWppXe7_KwWOYewYHVu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

The iris hardware block is described in the nord SoC DTSI, and enabling
it here allows the media iris driver to probe and use the video codec
functionality.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 827d3ba3a2383..cd57aa8b29c27 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -475,6 +475,12 @@ rtc@32 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/vpu/vpu36_p4_s7.mbn";
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.34.1

