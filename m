Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799859;
	b=akYtZ50Xzb7JPTQGM9ZKbDBwttI+aQWCAptWk1NPQaagi8PFJJMRCSEfFaAprWzWG7aw
	 MAgSg0RG+Zeqm75MtHKW4c1azgRKqpDq8u8w0eZtENYdnA//NgD9MYQxxoaIQ0YmtwY6q
	 igChCzlNTGhJSCPYq5xbAck4qQX0q9kC7U4hqWmTYo38ag1YUscKyKFAahJ8GJpNvMhU2
	 wSof6tGGaVNw/pimsr2aEQ4cmt1HhGt3i1Ds6ACIgQLYbzHIFh1StKOPjO0sy/XGtsN9u
	 twQHIfvhidWIRw64qcXf9H5NfuHCz2VVZdkrnCq3fcc8I+ynrZC0radvT0kIy9HZGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=iHQohW7zICDPRlGskZEdw6j06ShnUWuFhQMneZKjyV1f+NUHHPFRHKRYlJBK73n4wXe5
	 XOmGbk+2O3wty0l3/7HOCtZTP9D8PwQ+KcOu3G+9H5kkY/cr9PbFXr4QtPGD2iYVrwt57
	 WkvmMfB18bgv66Mp4ByDLsYQAxW6qgnOuSNdfldXFxROGFPVeHwUe0M827TzPJLDmxGlk
	 v0+mR8x7Vvc+1B+6djAcepngmjhPLQjheXjAr1HyrKcbnJQWHASKBcxLVF8mSbFz6EBbZ
	 EILgxVVPHsfZqD+7e2zVX52gCLc7PBEFoVxV1nwLgwFlTR7MfehlwOaO5BwXYw+K1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ20i3dx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPg4DZqz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9EF606A33C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9EF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ20i3dx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPg4DZqz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94I3bY025383
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=eQ20i3dxLhcKHMZk
	dMUDO4Nq7QkPmZCyGMT0dbZgLdXQjTc3JZu2YCn4ePiA36GfDEOrkvIQ+XfUie2Q
	t6vOMAumIWwGe0shx+deWH2MEPR+tQBcQDv8GeyRbkPw+eJEGDi2NI8vfe6SQqtN
	Xl/DZK6PUe3f4AL6Q2pZmr27c8061Cwc80XkpKpFPzgUVJfKNiwKDiruam4r2Ybb
	mBLh6TzAAspxBc1kloEvSwwgN5RwEAZbtRaFR6NWqf7wDLGgTStgx1fTBdVXui5H
	X2joc2+dbMm2HXtHFafg1xF0bkRhouCnbSoEXNqxu4VFNsdkuyhv4r+xQSEucrZ0
	WyAYIw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerera4w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:04:17 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1454948c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799857; x=1797404657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=kPg4DZqzWM+7MUQOIcowvzKrbNgeYOwcZtzKfoOCs1bqKwRK9N2vCgWTqYQIQDb0Ud
         AIFbT3A8siNpMq17bONX1+IHtxB10d1puy1W5XFUqO+9w3BT4tbMPJl7wgUDLDNQsjG3
         nH6CW4hq5rOJTbKOfMwF8dhKJfOGNR45Ey5CtPN06ZoiGBCDe5KKdwL7w5FAnTfnZB60
         siAXrkIdUxU+V4AwbXIewo0Q6uZ0SRHN8MKTQ7/5l5Owfx/WU1fQM4991Rautttu+duu
         rLe8mBGZzjcuh3pod5lpXdxsLN5AZZ0rUTPo2k+IX1VgDus5KfBNynbqVFpq5vujpmjR
         LEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799857; x=1797404657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=bCNoqYE4SuzGSal/e1FtN6DsYjlJhKX1wh6LFM65hqzeBlQxnln3UYD9d0AGv/JVCF
         d4nIDrLySOyAhaHfHw1BLyYn9PS9XTL+zTdAPNegS8Y2/YUAusZJhHjcuzR/OpY5/3QB
         +YbCJX0sqefg/0n3WzrJA8VaSNxsc4nYjVD+DU4V59L7ETp7X7EtIYM0Dl/KvdZ0w/eU
         k0lm2At0kG11FleI4UHw3wxLWaDhqHVsB+XoKdVMuvG93y0e9PHphx1dPD9FeB9i7SmT
         sNN8FZJe8saNYyQFrG8/mdKwnIe/ncp5DQ8E2BNstie8pGTDrxw7s4MKPpRPnfBFnWu9
         Y3Yg==
X-Forwarded-Encrypted: i=1; AL+hErF0kztsiOmLcoARQwEN/MI40RQT+rcSXd3p959Q6DahbYYGg11bIGFz237u0pRX1reZKM1T0GdBbeabX7jq@vger.kernel.org
X-Gm-Message-State: APuU4Z+za9DhVJulp9n+gyZB0DoaPQcAAraXR799wn1aXBLXsbHX3e+c
	2UUrVtPFCxu3T/v79yyE64zDXVPlQihrBW035+XPTVgGz5qRWgLo25VGPq777xZnc94EGVX2Y13
	P3rEiSjTrswe1tnBWBcalaEiq/e1og2qU8kzgdB6ImMyxZKxreYLwGf2SbBMVW1N3brjj
X-Gm-Gg: AZFdTZcSOSanO5P47HnGQbd3FtgGXw/EbrzxwxA3QjpQnZqlpzjDpR6Z75QV65MroxL
	66IX+i0wtOoaosp548NokpFR9t1CZNJ2ShlBOXeMol/ajtOs2qaDDZaS8JS3qOw7vwY5iNoijFG
	0EI4Ez1s9GuYxxtpUUYpzvTQdjFrz122MWh3EMrXiU7HDMA4qlte/cm+sIN1OAmalkzqVHpuqgb
	XcTg8wuZQDROMM6yK5nYLycyh7aRJvGhIwj7et8yeWeCATn6FXfxKAyVSS1PFska+RQihw7It2t
	ERaUntA6kHN9/ss+9GS64TX5nbbB1CZLoJQGpv2r6R0Qugvx77qx0i72HWcSSaAfAFAjtjvux4O
	VIiuVVfY5SYARbPpTTwMjo0JJdKnjQ0rlDPjfyo5iB/HGdMxzB4g/Hx7/PuDl1+a14AtcE5bC2q
	fluPara2eujQ==
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr1326911c88.6.1796799857213;
        Tue, 08 Dec 2026 23:04:17 -0800 (PST)
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr1326887c88.6.1796799856626;
        Tue, 08 Dec 2026 23:04:16 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:16 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:45 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
 speed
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-3-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX4TLoub/E2QJY
 APzn37X6/Sr8Bv8zULOiqdvF/srywmqMePBorZ0X0q2b7uiqS2l5qCYg9Jb67duAi18rQUzSF1i
 +fpR4BmTxhq5/cApjqutGA/PHz1WwguG+zeMKfeBwMb4LjW+wb+TudX9RVIzPz2OJj7zrDHz3x6
 HcplSFRrby7a/aUO//XN8ZsnoNfVVNpG5DsvFyZrElRNbPprBBx5SOyqKcoZ9xl5xc/L2EU6z89
 dY5NIlTmxPDisDgtWjCw7yg58zou2HVYpvFa3epeoTu7BmmpLkmFjxn+CxWhX1XMRHSfBDYt+il
 l2PmEB1N0hSLvrSJZSL7OoLTr4kiYu4keL1cXmEjMtZTmcKG1peYBqMxCQ9BgLRMORIENiHgjji
 zq6TSf6MifVA6LNVkEIgKX8GKZOhWrG8k3vp6s+SOQNRyt7YtTURXzTwtF3hqijNUuXjLgnZH7W
 MRZMlxYjT5vZwYkrfQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX8wddLjUsAjVa
 fp9Q8Rctg3VU7ypEakPsPrLUTGtG7rLXKCcA+o0CTDNUw4O1qV+ZrxIRgKODJAjIkkK2dZMgg+c
 N/VKtETSAjcK2N4cBsNdvO9Qs3quGjs=
X-Proofpoint-ORIG-GUID: Nfa8rO5PQmmugp3-2Z-cG7fK3qTqe67f
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18fd72 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: Nfa8rO5PQmmugp3-2Z-cG7fK3qTqe67f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 50MHz, G1 at 100MHz, G3 at 200MHz).

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..b9e21108637d 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1498,6 +1498,7 @@ opp-50000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <75000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -1510,6 +1511,7 @@ opp-100000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <150000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -1522,6 +1524,7 @@ opp-200000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <300000000>;
+					opp-level = <3>;
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

