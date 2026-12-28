Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464006;
	b=YAUvsSGO9Zqnn5yGnQEZr8yO2CrsnDcPaLfBMSV6aGHjj8pcL3+syORoM2WDiNacr6mf
	 t2k3TdwlYywKgG3Pe6d7FeED1XX+zDJKgAn8OJrKIkbmxr5xazK9EgbImOqE6jKqoFqtJ
	 MQpNuQ0b/KCpVQVCWiR93KMx5QNMrJatl8wVeHcTiz4CoGXSV+ZXqrIwP2i3YKTI2vnkJ
	 pOn7nP6qrGjlWUUOWmaM9gYOQh41BHoYLTwh5rRtjUwc85tTVYsRdQh3VCe+NhuSUVmeG
	 NTgm1SVs0/RebaCnAWqsY9lXfcc6vUeHP3k+310l2qW2vl1orWAA7yWQQajFI3gn4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GwsBzxzL8u9LUXLbrU/UxnFDDlYOA1dUBaL4e3DeSNg=;
	b=eWfZmDrAak0UZB9Z6qoqoqjT89YpMrNKEQfzKXV+mfC2Zpwec4hK/ca21fZdj/HEBAKX
	 4R/GVWeeYMHl8wuUrrEXTDsLkC7MVr0H7oo3J4m03by7C5vx7xZ42gezEDOuQIqHPkPRc
	 rlin2PV08uXAlLSQKkv1J2a+XttiLd5I+Vq831UFfLmdRO2Y7zcLnaXMYfXS2g6ntvnTv
	 pyyAW+NCu/nSdGA121bKMfLg4R+xLVb+fzqRhR8YM6a+GHW3UAraOAN6qHGgH9u+N5YSx
	 Q1zm2xghzVyTDT99+cdBETq5UolcZ6tMHiaXdDnFOz70UFDb72iaAscCYnEsGKIOXIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ccS0PUHT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5Taqk6T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7020B606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7020B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ccS0PUHT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5Taqk6T
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpTjg1161522
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:20:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GwsBzxzL8u9LUXLbrU/Uxn
	FDDlYOA1dUBaL4e3DeSNg=; b=ccS0PUHT6Vzihlbxk3/ycJmznuVNeUIEoLuNtY
	syvgcTfo0IWCvRpG9fdsfEk/2Pn4CjMSaTOSfUFZ3Bqi1VAedLznqWUOUZfhxr7z
	Ma9uJ05JbRJoAlxKf50O0FocQNxPjNo+4W/aS3Al24ZQWOLQT1PUoIDr0TGqqaWw
	CNIV3S5x9O8NOlaCgCVUJlO1ZcTVl6i9F5AQheeD09Kw+SzKoqTwLbRpqSokNBr9
	eWL22zLPl83m+JzofI3RuaHOfHccq0xhw/UvzRPM+cjvqc10i9iW/R5LsXKMZQjK
	JyQIWT3YKZPcg0Bbz+qeOrekYC2gFjjk46L2p/yYnC7F6xXg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn0c06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:20:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75e01so730685585a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798464003; x=1799068803; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwsBzxzL8u9LUXLbrU/UxnFDDlYOA1dUBaL4e3DeSNg=;
        b=O5Taqk6TF/mLnpG9K1zjJ6JN5NkqCsHktqChzOrCT6Bv4qYMyuNExEuoEqDk+jR4jP
         AHYWjJLCVcju2qjIV21CQIFYMMl6i0xXIyHiYQO5N9sUXB4ogZjrnTwGaJP5dPxe8F5O
         bMjPSxBvK3QQyghfFCqJFCpu3iKL3fNmFXydgmeVJaH+yxra+1AdRCpffyPeKRwGxTwY
         /6VT8ZEuVQUScm2E1AbTnmBBIJSr21A8yBQ+CoeCqHuuc3SiRbM5ZUg462PGJ3TnWKLt
         Y6FQPUG0+Z1gFtmQhU8AH/ShQg+IHPOetLyJfSH6e08YWl0K4yRo5k5B+w3ohvh0P4wD
         AM+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464003; x=1799068803;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GwsBzxzL8u9LUXLbrU/UxnFDDlYOA1dUBaL4e3DeSNg=;
        b=XTr05WC2foTzpFijkhpE1NZh886cfixl6NPJ6mimegNpjSMRrG4rAjUr0+AdpaHM3i
         8tYw7ZQxbHdR8ClNpmrCKdC9Qty3XjApHjevlu3mH2+Unvl1Bm7gG089+24xzpj6hfkc
         ZUZNkk5KzvsgqVKzlz5E9NccAMxKglPNh0RbZxy9WlNb5MWEVxwKj5ns41tfGsEMJmYQ
         w+q3EZ4zoLUFxdf8FL0muO8zkQXAMe05LMKJUr4IHGNdWxxdHkTNXF++/D3IP347im4a
         FxEOUX/+4qU8msvLPVwLVQdRB5S62NgX/Hi33x9E99XezuxN9ZRy2EI5NlFPTvPpfu2i
         APTA==
X-Forwarded-Encrypted: i=1; AL+hErEPMGFCOpsprBT6xi/QcoQbqMT7eTbh2ImzidCOSgNqy81jwHswL9MJQfhzTuxmGekpoBucb9HHWyqvk+US@vger.kernel.org
X-Gm-Message-State: AB4q+uHSCWY+B1CXa3LmU5JIUlRTWJQiJSU3zwVMvhS0FN9NfcZRI9ku
	/0jWqnOxK3i8+vbqupdFo2y/hqHnnzQG6IQFqjvsk5Is4o5g9VsG3kMwdWdUU3BaKh9v5s+qSx2
	Qyjfh3EnMvl5SyZAjnjg7gSmmjG7+uX7WzDaU/W9ESWzS04cGRiYKANss/2p9XL/Bg1IP
X-Gm-Gg: AZFdTZecjuHQ7hzL3ef3n1OogzcYHqaw5ssqNNM8gb0nAMx5h2I/fPkF/oeM/unCVw8
	3b5LIgmdp2qu+DpXVt84yU/crm5qjH+gxEhAxGGGYWFipjU488fD341Va/jTmnRLv/2PsSVsNa+
	JosVFhoQUwwElXN7vj1um67QLNcdQQDGze0sz8WXD79XyANN7vTrmOI705H7LlpI4uhd+LRt8Eo
	mqGjfBf2SJvG12m1P8pl/+YjhVMAnPDXuEupk+QQAZH1niU8Kb2cXgRDw90b57E1VWk1qoba/A4
	lTemGi88LNQwVBXOsKXgDrQWfl6F311Oy6xH8rM/gzhB2sO2bpgG0+4EaMePmtSZqg1b3G2UGXM
	RcCileocXaIXnRhyByIoTS0gJ+82tajvI1cbhP5fnGGY77l/sMxVk4GXduouRKBcwot3B0EpEut
	jlRqpKqpbE3b9IS2Im0ZWtGWLPI17rLXQZdESAMiw8brd5iWgpP6RFVVXKDN3bY539DDBnKprx
X-Received: by 2002:a05:620a:4721:b0:95d:462a:5d0d with SMTP id af79cd13be357-95d462a6066mr1603146485a.78.1798464003502;
        Mon, 28 Dec 2026 05:20:03 -0800 (PST)
X-Received: by 2002:a05:620a:4721:b0:95d:462a:5d0d with SMTP id af79cd13be357-95d462a6066mr1603140885a.78.1798464002980;
        Mon, 28 Dec 2026 05:20:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm26660161fa.25.2026.12.28.05.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:20:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:19:55 +0200
Subject: [PATCH] arm64: dts: qcom: qcs8550-rb5gen2: disable L1 for the
 Wi-Fi chip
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
Message-Id: <20261228-rb5gen2-no-l1-v1-1-15ba5e7eff37@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPphMmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3aIk0/TUPCPdvHzdHENdE3Nz47RkMzODJEMjJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAGEg3K5xAAAA
X-Change-ID: 20261228-rb5gen2-no-l1-4773fc660b12
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1501;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2hVgkvxUzsMBKAxMVKwyLpeIt5VNiv8SxF/lR2TawoY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMmH8qnWPIYX5vLvCIEkFOjRKwqe2YPWpRXQ8s
 oFz/XE8IVaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazJh/AAKCRCLPIo+Aiko
 1fptCACbKjNjVlrVNz+1N1ZLh92US0WoznhXm2bJ35Omwf1pGJiBNg7wQT5GTT75fQ3qA9S0yRD
 rQLxbNsqbt38QwnvsxXR6E/HrPDB5CqQ8vcm+/ssGtTpv5DcO2msn2r+lo4OieGJGP6fVz3S1iY
 5G7bBnrHQNSdBHtNwIK9wJA3Fw97iL2aDhb8w0LdQXBCX0qqOzszHKfeo48WMW/Wi6UZB/ygBoz
 D9ebEy89CHe0Ce+L0/F22XosFUM/Hf6PIc+QwYe2fidDcX3u/i6tW1VPWIeBTVZpYYgmwqYPC9l
 VzGq2ygvdTylGGyF6/FG6kYncJMunV3ykvdpxSgKLc5U1D1h
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfXzzkQPUyl1IkP
 eakypwKtM+Z9QtvuHzfk2p0xYU2mIWPuKZ+Z9QS0t66udAMKgMkPWqxlFw+PfGR/MtvZKGMlp3Q
 j23PlYnPfBHKTIvhBQ3MJgzNsMZn7ClaorW42RQcXyuuncq4z38k3dWAeynaIWqgVgzJmW5vmPL
 22gg59mTaSebYVBhE/L+fg6du284aJ0TVSLPtx1xKhnHJZUqz+Jm3Vo+4h5GFWpyy5H7gfkcUA9
 1bD/Ig8l4XH9Om4i673ESWMSFBJpWsaLmAK+3XH4LHxavK554zbtoZHlUekVihtRy1aAhrgCdI8
 FCn/ba/y5rxPBZ0GxhuIhTGWSP+Y39OOh8HJbnH4RTt55W6rTEFsXeqprZbssLGZKFiTUlklAyF
 8BGzZR91NOjjzmIV6n5y4M1Ekwdsp/XmiI6wX5mS4dKTYRsjZhqUw2UTUZAkd4XywRKZRc0pI0W
 Dde5Vqx5Aswn+jxI9iw==
X-Proofpoint-GUID: wF7ljVEN45WT0Z3AdywJEAq6bThVtKgR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfXw4VDFl6X4Phg
 98TFJ85RcAHK80ByvfgcFDlTcQ/XqwavqYGr0g5Izt8jG6tOvFtepBoFqgPipbrlhgOXkMncf3f
 wIrS+oDnwOPaJe8nvi7oiMTPPCxdCFo=
X-Proofpoint-ORIG-GUID: wF7ljVEN45WT0Z3AdywJEAq6bThVtKgR
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b326204 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=iZHGr63XvWXUa2g3PhcA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051

The WCN7850 behind the TC9563 PCIe switch stops responding soon after the
interface is brought up:

  ath12k_wifi7_pci 0001:04:00.0: wmi command 20488 timeout
  ath12k_wifi7_pci 0001:04:00.0: Scan failed -11 , cleanup all scan vdevs
  pcieport 0001:00:00.0: AER: Uncorrectable (Non-Fatal) Error message received from 0001:01:00.0

Wi-Fi doesn't work, and the errors make the board hang when it powers
off. Neither happens if the link to the WCN7850 can't enter L1. Disabling
only the L1 substates lets the scan work, but the errors and the hang
remain.

Disable L1 for this link.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index b7ee1573cf67..c53c30e8d8c0 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -1210,6 +1210,8 @@ pcie@2,0 {
 			device_type = "pci";
 			ranges;
 			bus-range = <0x4 0xff>;
+			/* The Wi-Fi link dies if it enters L1 */
+			aspm-no-l1;
 
 			wifi@0 {
 				compatible = "pci17cb,1107";

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-rb5gen2-no-l1-4773fc660b12

Best regards,
--  
With best wishes
Dmitry

