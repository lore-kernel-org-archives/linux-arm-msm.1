Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279868;
	b=vmXTHmvDZzVYetCHQHub6orEQtEtEsQtvn68LpLp+f2T4HaSP5Jk/Gbke48oxty59sUb
	 o0Qrg3jURQezSEP2x4LgGLQakGVhRv34NgcpNbaXaYXIU+WLgQxSMzpLd+RiHl2O+qKvE
	 Ys1k/XxTXu7dh6JQHw6W+E5H0Idyyu+hGpB0eAlzSUY33z51KyZoJ4berXDD6Po/QlTFL
	 s2aPwd9iFHWaAux6B0WJG88aFgCEIfE8eQCaFhM7g1AsK2XBWi8XvDQhQTJC8Udq30Uox
	 AWBmYPYp3kwcL7Uv5vkZNkeGzkb0xW7LoAeoe6fs820kO7keUTFld8B0oggkITodScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=;
	b=CwwyLhTWi0LraC7e9EeZY3fT8SWnZndTGebtfTp+WFjLcimtBH9jgwobe8t2udzFyy5n
	 +jCgON6OyuiSM/jxbtg1w8Yy5SNcfTWnshoIS9vOpQfF+DT9v11qSVHLMgwAn+rSMaAWc
	 FhXbyiNV9o3yW3igpjrT/wqEF8MBAID2qKHo4Dfxsc5EsB6rP6Orr4clbX0rBVUg2Sst+
	 O5xVqf2JosTUIblyw0g3FIx4FDYpUK2vMY4yPDgVTrdL6GaLKF8CAOaOpIhCk7DfoeSNQ
	 oR1lWzgmJZhlB/bH5paKap6OegdXRKct9nwQKLdZuk/f1/rqf8Y4Y3u31kzQFHO3apg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6IpxymK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G85i3G5B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968DF606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6IpxymK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G85i3G5B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3363UN2727111
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:37:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=; b=N6IpxymKH0cWr4l7
	knllSeTjywmVu/EBPrScRYBNrlo+xWN3ZmBj3gfZznDnntYYxw6cQzVoa7YE2AYz
	lhsQkgxKZuKFZ7fq/Wqw66KbabJp8Rt+KG+oJHK+7nbcwOYa1q1aG+4n5xPZiw8Y
	WdL2k9YX9eI2RhpVJEL5Bo3en4uWhunT/wo/1/tH50V01X/XoGZKuYZTgcBHiU5I
	8ck9lrLx9Oopuanyvxv7ZzmOzdW/CAapV20shVOlt7GSVyiOpnG/KGbmuynzy9r/
	9E0Xgib42ZeC2PFmGkRt3BzYbBI9gV+ZiGBHFSsBRSJYvRMq4JDTIho1kN16afry
	7qaZ0Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyutu2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:37:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso16981623eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279865; x=1796884665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=;
        b=G85i3G5BgWXhGAPRI4wBlztnhG4EgtaBPN7PcP/EPJnBaL75nCF91PcCwqo6VjYkwY
         /3dZuVI2WnarS11tn9lms26r2tcXGp61NMYV9bxqjuSYkBsU0LfX8Q7c71wdmbR0ckoZ
         kTY7/PwiTO8mfM9mkp3nQw4z/VnJp0bhQ6Qewzc3oQkVu1p57d2PBfHCUrgE3cVX45l4
         Lxz3S672jEemkgl7gRi+U6gBi547OHvx/hd/7fCHSNmmrRxQvNtSPDCmcRRN1U+hl6IH
         vMz8IMT0QINI5OYQhHiHmf64MW7jk+4Bt0WLR2OObsBFW0PagyNuTPRGt5mnVXK3KTh0
         HHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279865; x=1796884665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSsRERmJ6uw4mnd3k+GqHW4g7rnIH3x0xAwJTNj6ruI=;
        b=HhiyMKFvRhk0Vx901IPHPhvJGAX6qF09rPidpOxDZo/5RofAAsFJyPITiSADJEwcHj
         j/1b+fsblXBo49Wa/LVJjd5H8FiPtYhkz0HMe+dz6hynilLRDQxroNF5goNShieHguW8
         HCL8/LYQ/pp6xepcDhF4blwa2gLaSCgrlf9tFuDs16/p1hr9KUdqXjnqXM/UqatXp3QO
         YKdbaQH0Wm2dToBgxzcR+H1FKujmNk87RvfrJBGUEFVGn3dTwtLhQWgl5Nd5xZ0mjmI2
         jVmRBaqL595erQXRvvcWHB6Je4fnP4VMfGtO2fIzYRT/4NY4xsss+sOCKcUE1If83xtV
         2Qow==
X-Gm-Message-State: APuU4Z9giR2lzMuYuQHyEitpBDdSi7YvDED/bODRmjPBu+Ln5ZUD6cZg
	PU6VYC6fNA8MPg2n6qbgy5sfE7fq/Nfwj8H/fnJd3oAswPaATdihovt7LeiVrX2j4fdFJqcIClH
	AdUdCZie0g+3xegdAnf8Tuv8e1taDHzuSGVTVEoW2wjfMwrsY5g+bG6m0yEe9kYLS+/3e
X-Gm-Gg: AZFdTZfOqiO3xLW1hyBUag+ekdx8fqSOxgX9ImhKYwmgZJMyDsLdCyWPne3NWXBI9r5
	JPjFrSQIxsoM4KS2ooUbPIMiv1C0rNdsSbqnFNURbo+VHobh1MEPqVuVCg4T5CL38ycQG5pm86m
	+WrCxuJa9TTz3Qu6NJwZpSDHG2hkKeCwK4IHKXx3/54g4FsrSopjzZpjWbzURm7GpA+cxzHUooE
	x6IVR9HBLNpd3uuzCfY2GllPQfxk6Y56cJ0MxVOwzqRkkp7Ea7b4yVFHxMUX7ABN3sDwAoZhLma
	H4CS9iyNI5RdmNQUeOkFiwLe1IsV/9DZnUbI0XbA7ljNm5LO2lUiXeEBCC5xA2SFa5on6xeELYM
	TZx0SEUXKjGIuxiyXmuZsax73lIpBlOkLfvsTplwCiJkWfEq+20rFBxmc3VK3o/RIvvrAbkiCDd
	Nne6Lix1AnqpdocJN1FharZY0yXMLuqJsdU62OJbuTSTex4/ck5tuDd6Bo4s3RjHvpelR67WlTR
	bAd7d+1yc6+
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37980756eec.6.1796279865446;
        Wed, 02 Dec 2026 22:37:45 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37980732eec.6.1796279864889;
        Wed, 02 Dec 2026 22:37:44 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:44 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:21 +0530
Subject: [PATCH 4/4] arm64: dts: qcom: ipq9650: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-4-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: OAoi_SveXim7mmWAcdNNEwSDoqAJETHE
X-Proofpoint-ORIG-GUID: OAoi_SveXim7mmWAcdNNEwSDoqAJETHE
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b110e3a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX5wvhjQz3f6Gg
 EDN7R7XCw+Zff0+91S6t2b+T1j6KxPr82Xa96hTp1EZpy4GMmYgjhHmM3ZPT408dUyKzrSx6x4L
 PnV02h4YgSvo/VEvGop4LJAblEVr63U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX3Q1j8aiEvRBQ
 MYiacZzIOdsjGSpFyCOijUcudA9Nn1St2ljwnBxvbACbpsrarfUdrMcJKdHJ6Kbq26rJ+pcXztv
 RNYI5v0jj0ukAtz8zNF+smTAS/4p8NZOKWUSl7WZ0wXNmZFKIsesAcc+3JSf2VRQ7fUR8/LE9jZ
 Qg9MsKdTVAkgUhd6o+gIAsxx6x7e3bnRt+Nq5DJmJJ3t0dkSfH8C8+46KDaMJRBUdjwMWX1qemp
 qIvAOrffwBC7tN4PKqY83Kwxsiv/lMe2KmpUDQvYSk6k7RvtquZILV+41APEa8z5iT8juH5UctW
 PgNDSeGGSDQsGeBcmsXy0bY/cKY53RtHYzbRJrQzlwmoNMvgFvtMnWlzHqPjDWsENd127zWI1Q2
 6B3oqiwmXXmOy5N/MvKuYN/kH9xqWYvgJtjKQenwUy2K57qFeaQNg4J3b+X82q8cdWx0VPPmQa9
 EcFKA/A4yQWXdMuLqng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq9650.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq9650.dtsi b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
index 9ace638e43e2..19998812dcf2 100644
--- a/arch/arm64/boot/dts/qcom/ipq9650.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
@@ -428,6 +428,7 @@ sdhc: mmc@7804000 {
 			clock-names = "iface",
 				      "core",
 				      "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 			non-removable;
 
 			status = "disabled";

-- 
2.34.1

