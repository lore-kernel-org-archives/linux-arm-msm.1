Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199321;
	b=h6tGoDQQKeh3AAz9tXjc9/1DQZWmmwc4T8Zv4MBcYO1sZAP+HHpmRgysnHn9AfpR7fXT
	 v0wXmj/cGiT8BUDYX5EVKf7QS89NQhfJjGOuOiSo3hmmmTKnTCtMQHmXEkW80Y5I9XHuq
	 C7SceBWSnChbZnjGdhEeSVQDdQTPjIKkB7a5YX+Dv2ib3iRjan0KDG4/9+Z7V/Udx2NVH
	 xXvE/Gn5fJVaCUe9AtLE6sBFtOcmFbLSZO1rtoh7XlgfFZSiOjptGu7JAZSIpGCgFbYDN
	 4BrJ6CgjI0VCIsT09fsAvDoCXD1qwCGqJ+x4C/OG98o+5WFHXrVdqOCgx/ewRSKPwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=o9pEjX4lXcP29+18F4Dm/1QC6/EBzfku0dW2iTexsCHnP5XPoya39EiK+UR2LnbE1Xmz
	 Tf3HlJiEO4D/PqkMVX517fkuUyDm3G58QdQS0/Ri/mtu1vL+ZMZpZj5qq7TZDN9m5CF+v
	 Gx44PAhSOtU2bi7NEpeLQXynxphXP1IituDrTWzFJM2jKVoM1OEMPjdXgMqHPGPRDSe+T
	 TM4JIoKbAwloWMHnANvaoQpEFaWCaQraMHr99AbniG7S3e8SMO3fcZYDdGDt4dOUao9tA
	 rJuHVEBfetZE43UikIz2zvbIYBVrZqN31m/UxyvvgIyFzrrhgTTDdhmCrr10GUHpcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw6pers2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWBaT+Ol;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECBF606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECBF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw6pers2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWBaT+Ol
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6KA2382932
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:15:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=nw6pers2fbBRmJ69
	LtV5HfX9miH6nmHWum5yPGRJoeSLC6swPsyqcpqd1To46AzWIFvPTaZlVCMetW82
	Xr4dTgNLcKT5iwoQnoF5YNNhq25xE5gi6b0dGgglxnbfABvaElXNYckHtLG8XgBI
	0yPA7+nJ32FTXnkthijdwaN2EowdIX/2HM87gU5Y2ejkYRW8jpVT7DVqlBsE7kki
	0Rfbgs24n+gJzb22p111pNHHQfr/Jt6wm3Yfj/zB0WD5veL7RnQaBtxdv7CLG/pl
	MnEWl0Gp/XSCsu6X5wbS5RrMqUJAvwsnsOhjzTF6c1IsE+9lD803jAeci0ifuWYM
	t7nsAw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j954-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:15:20 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so6627400c88.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199320; x=1796804120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=DWBaT+OlWL+XaHIBB1i3RbnPC8+oZyQNKnv1IayAT6spOFMYfmDPXzYcjnfm6/heAn
         Z4Ri1CH1uCNgdWr0H9Dx4Dp40uiPupLQ2ypKiAOky0sYuQujd94pjn4OzerbnzDaYeQj
         MuB7HBqLLKseaaZdFtkWvpDC6OmwKoSo7AtdpR5TlxkelkKNdDslkaoalQe2d5UkPXeR
         MRjSTuoWaqG6wYU0UCDNMSBQpDXkpb4ZjYLkS45ajQk9Do+qbchCbsW7DkLIFS87thG+
         vxV8RdxHuvqaeRh+OGE9VfovHT6CxgToEVoD6q6UvYP7jutub97qGgdMKVnxFq+YXoPm
         NoUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199320; x=1796804120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=PaP5PbXUPRXmFM7fjFKSq1Q+K8D3TD3zt+ZPtSQtOxabVMcVa/BY1UV5P8WDsNO1GO
         K4p0B8G7Lbd2k1/MHaD8JrVuRw/3s771i7b00WeUw4qU33jPPCX8DgpZ6ISVYRThcJTR
         d8HJJOnPqNNwJMdddkb5RpAVCOiIXtLoPMnWuuJsgFsBNJ0sfTBD1kZM9XoQ9hNYI3zv
         i0D4vbHgmnW/zTAoM0VVaTwpt+13lyTzXR8AlQc8SZKyh+uuzsiLOKLJ806XPc5+EGBP
         YdnRQFklU9g3EXM9boH4XLOsY1V/JqAhkTSKuQWH+B/zbZCVzz2jr9vFXcGzFxOl1l0M
         D92A==
X-Forwarded-Encrypted: i=1; AL+hErGn7LBmMtz97IPE5bAxiUE+x7rXuEoLKIjA19wtMa7u+VPAKMJcP/iTHINX3dWSZntIoGZ+8fLSgOO2xoF3@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jw1tIPx6WeBUmGxfqWzlcnnG4DtASUZKgwhy7sHhvp9rFcj4g
	R15BpwdLoXTYHUVPXKHwvVa9xpUMpynpgNs5aL7tu1fIc6g+wUBoB+ZRWmJ+GeoSjW4qxsagZWB
	F0GSSLg/v7K/twWWT+SOcj+PMBWSRdJHDn+dlChP0yJLv072nQnwL5QDzyHc+Me/5RyNT9wuojI
	dcluzrzQ==
X-Gm-Gg: AZFdTZeTu8XbmIU25AodLED3DEVO+3cH0tMT8E8kCXuvjebS9BH/0US0UhWsQz/L0wV
	e2fLx/Xj9c13x6lvtAtZxIxqqJtao/6/9Pr+D6ZAuqIaJYQw64n7CLoAGHeSUv68OhlMzD+ugyR
	MX98DtlU3NG+xqayPtCugk1zkftDUbV4bmGfsEwtBoMV4DZbh/MFqw0fESL800K0ykpk7oCXXcH
	/ka79nXfd+qePHLLRJ2m6XmorHnUHHb8qwhzfB0AwZ/OfHJOum3FWqvFyqh+yAPUQ/bf2bb2e+Y
	0m6yjpHiGiGE/4zOUtwGQIJiBr061zZ4oLr8yL34P2QEeuS6k3XA15OFSiHFwohW1sDQZbbAFV/
	soTVOAhJgScZSoUipRtL1MkFvfFzu9jwfxWnvWXOIsNtp5c5XDaMhtEy8Yg2Drr+fwj2MghCw1X
	JwfofKThfa6w==
X-Received: by 2002:a05:701a:cccd:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5568234c2mr38548444c88.1.1796199319775;
        Wed, 02 Dec 2026 00:15:19 -0800 (PST)
X-Received: by 2002:a05:701a:cccd:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5568234c2mr38548405c88.1.1796199319139;
        Wed, 02 Dec 2026 00:15:19 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:18 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:44:59 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-2-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fd398 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX8RlhHRvhcyGY
 m2+woEnIgK1AjE+tRHo+5NPmiAdTtTF8q5ciDd0eoMhc+fnHVqiRFNU0mIZldDsGrux/4F/XZML
 SR5qRXHm0fG9r3wbPiu+FkHuTmlNuHk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX+Mvft56irZNl
 k6jSnxqshOH8O6NmB6Wy4EwkyT/0qFultBLSlx0vPljVN4C4VElFSV62vabiqyQdVOF/eq4QvhO
 JiY6lbBHehK6MlHJBnG26lxEhL20kR9uzmi5CEbHLBZGSvWnlY9M+EOXbbmr1QEPPPRYqcuDxbS
 rduXlrscarRnBkrYzggYzqtfVd8L98N+Kx8TVgKHDh7YUgCjrMqvR8z71DX8xQZuZlXODIwqAOV
 +VT6uOLRM4GS0a1apc6+3ay1wtZ+9R7aSNE0BlQpWYr63rc8Ht+XtnVDkfZjCk1ys8S4hDQFOCz
 6aRpwhMlf/eruAY9LPedWV3zi3DwkhxhI8iIne6snxSh6gcyt0VGPeVv4uGI8iUuw/Pbmo5tdpo
 DWQJi9xlAcbpHFM4lngvXLR/OsS66dctVwHRRxeoMwtaw5B6ccvMCOuVf+yavrdC4VMom+dl5V/
 y4iD9z8YUa2WxWsMXDA==
X-Proofpoint-ORIG-GUID: 3FGy5xT-HkDRRo_BiU2sHsORgPQ0n3L4
X-Proofpoint-GUID: 3FGy5xT-HkDRRo_BiU2sHsORgPQ0n3L4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020032

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 75MHz, G3 at 150MHz, G5 at 300MHz).

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..71c8a428de51 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -3946,6 +3946,7 @@ opp-75000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <1>; /* HS-G1 */
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -3958,6 +3959,7 @@ opp-150000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <3>; /* HS-G3 */
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -3970,6 +3972,7 @@ opp-300000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <5>; /* HS-G5 */
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

