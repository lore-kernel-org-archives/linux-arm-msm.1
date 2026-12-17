Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517226;
	b=1zub56cng6Q2rNMSZ5Cs3vXBvfIZ2Spq5oOw75S7b5B2CqndBM8IUpJZ4wUGIhEmBlYu
	 W2vLVVF+EYD8C7CVKh7JmUa5mNFYT5F4EmwXTuHfXC4EOepzjPu0bl9b789I0HNdxleqy
	 hZDN8iUfmquVkpRXTsmoa4m3d2wR+Cd0eum80wbLpHkgZjz7A6JJVUnA/+oEcvECNcMAU
	 Evqn+RdAlQQmWOKTPmhGHo/emqST4X/nR8dWoO1N0AvSw/Yn02ZonqOzv9tOYCLR+Da62
	 606BbEvSvzoZTFKnhjzfVGi+zy29EM125N4r2WhznGU1zRdco5AfT/uwFwuvY4T4NpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
	b=ZVbEPfr4FXA8XeY6ASQQA8XKEM6NiqGh2a1KUK8xmx4CalLpReccGbqpfRWR439YUoRi
	 o4HZXM+aZl9hyn+WUeul7nfgochu/QG34/cuL9EPsqj3OabHsWQkOYDVGvuvnubN69yJP
	 qXuCBndzvk41/aVj60Li0kwMNyUxUw3k+aq/wZT0FMWiRru+QnCMawgDO/FejzOGLRBph
	 tF+vrctc/LnBDoxj34qe5KZFrrnW/EzaWm/fjMfvCqIgJnLGWNBmPUQwwXz3Wev3j1vpS
	 X4Gzeb4mVW6TJDnoSuOA90uCwD2qw9vapNJDLap/wqL+sjhZbox2RVJAbapVnV5o7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IpKpVFf7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/QODKC2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2932F606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2932F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IpKpVFf7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/QODKC2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQgPb3463655
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gCM/5ntc/IkzKFyvFYqGr2+L
	2qFn4k2wQdAiYyueMyU=; b=IpKpVFf7CgGg9rU9F/KG503tK9aYKmBVh5wS1Jez
	eqRKWJPNsG4jfG69RXKo/arjZE3sNLR6r1HQhZOaAAKgD3l7U5wv/XIptYWS7BUi
	vMr6uHcNRiQCeO0dMClNJFwc7pUPS3CCh1jRMpvA54Oox4fv3Q4ncSAvbvn4BC9U
	SNZRoTKMN5kj2P2NaN3K20YkvYkCY1s0SEl08CGY6Ci3S9NPraRiWa1QNYxYWQEH
	+xQISGIeMtV9gnZELVsVAQqr0WWTfY2Pjj6+IFUR3TZvqpSZnp3o6GNW+h/krm28
	7vlwFlCMgwpouWYXyEJUbk47R0/9BSLkglm9bvjBNxxF8Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjfyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:20:24 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1879ade33so92151241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517224; x=1798122024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
        b=V/QODKC21VqYtRPfXBF8+mBSbB2PxU1YgazCICMlkDYXwmxNl//Qz6l2mY5Pul89QS
         M/+KsEznw/cSLVvkE8X0jiSQGhV/hAhNqyiUVYdzjLA6a7ExWcLl9ClIb9b4ToF6LS0s
         MpScFWtgfaX+2v5bJ5kPJQa4xjl5gJPGRoyWp2IIFUm8BhR2Sl6PtnWreTA8/56GaLmP
         W7LyWkSMv76VA5hK+zNFYKrnb8p92L0TpYWIEpXwlg+ZZjsSta2p79p3bC7pZn/oQ+Te
         VByU38UO2pTIr4NAhqL8+/8Awaz5oq2rR+frmY946yAxCNpMtBAXqoP6T1vk9rUzlYtt
         ++iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517224; x=1798122024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
        b=LFyKvLOVbezQhNz6TosSW2Nv+/4zn1jovpUllEGv0a5bN7+JFYygmSvGfYaRRAsuF5
         aAvzjQOm/4u2eYEAMjJLS2SGnkz+rcvqv6p4MBsk9tUPckyJbZHbgPWInbRwwcQ14nqo
         3WPkf4oAFaPgB6abwFsRwNu+6YXAA06v1ToM92fIO8E46rfN/YvCckvUWmq5LFezCIPL
         Vmnijn5mio5wgOqbtfgBG861KcD4TBaA7T83XEKsQhtfpMkciO/g13VLPTzDYrs4ow4p
         AItiUzynajqD0/c11+IPw6V1nozgxYjzgGx+lWxZj4P9ISkLm+oegBTX22lnHvN4GPcY
         YhLg==
X-Forwarded-Encrypted: i=1; AL+hErG0LCstkfxO1MP7tiQ2ZRUO0+LZBDB6r11uc6yfjDnI4d6Le7qoskPC4/AkBftdz3ezwIsDsbdQudqDltez@vger.kernel.org
X-Gm-Message-State: AB4q+uEV/K0gNyHBwWw7MkJw/THjF7g9BwRj1wBPyNrLyKd4nAI34jdX
	X3eH9Zz0l9HUNlFCNcnF9meZSxDQDSCCaX4GWAWg1L63pVPDFzmKWOkZCRC3fWjc2ZbENEyFFeg
	Bw+q/A4TCuOAxg4S5IZwczqh2Mt2FOmoRnkXOxhuOopduYV4OWykpPkN+Y/9ChL1aHJz4
X-Gm-Gg: AZFdTZc2NSqjKyTldekQDi7pbI4SUyE0VpIgpT9gJElenI6PZ4IZ7BigxcLKXywUWpM
	qQ96eVFlbwQu1wrLjT+UXhDfe5oNknICsN7yPIhKAeucViklU8tC6QEWfTmxG4gPodV4asdSSEn
	Mi2AqAEMZ3JVUW+OEimqjo9vbpkjj58eAjqf9+eK/lwA8F3J4ejomaMF6f/a05zNoTxFFom8FEw
	VxOF42M5CWwxvtFaUCwaoCEThRc6a0TzxWgqiyygSDYCMnMHjnaVKm043Ru4zm2audPIjA7GVll
	K6PprV55eALI3CA0QGGZopJl5lODlIosFaSqZeDRoottSO/kVy+kzlsRF3HDB3+LmIBOSclIEYC
	YYD0oPEmxo5auSq271xp2nUzB1GGfQAuXRlMaYssmEa1bgz2vlyM9L1Bit6RUxLIgD0us9bJaO+
	4B
X-Received: by 2002:a05:6102:5127:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7dd6bed4cb3mr578363137.3.1797517223978;
        Thu, 17 Dec 2026 06:20:23 -0800 (PST)
X-Received: by 2002:a05:6102:5127:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7dd6bed4cb3mr578289137.3.1797517223086;
        Thu, 17 Dec 2026 06:20:23 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm207403125e9.1.2026.12.17.06.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:20:22 -0800 (PST)
Date: Thu, 17 Dec 2026 16:20:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
Message-ID: <otbesnuhsamifls6ljtwvojpvfodycvgm5em76lheslxd4j2ms@bq5gv3todtfe>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-GUID: xoKmzwdx52mk_3spBKlUDIf_Akmr3UaN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX5Zqq7bm5IHHd
 pzYt0upwlvwBAZSWb1ZbNOVFJoZ489IglKqGlvKswf0nMgcfeat17EtYJ0hvU4M5JY/Ixwf9iz8
 5KK+7yg6aTfj6NE8j5t2JsB8eaI10rPCxk9M6bFqKU4p1JvdjiKl9Xp8REM4iQ5J6eQ8ZgNPWuQ
 ohlMgAk3wu5B93ALTuvRmoHLtVwe8qwLITBJr8gB3dmVahjIaODxVsPUrAtwrwa5xYs5lKAJEoT
 xGXkZAAgId2Liz1p1j60Va/vAHvBu1/Yfv1PsDiPlJGQZLa0UkXu7dywWPBBLp3buxN1f7avW2j
 hH7CRWREj4I37Z6JqYiA/MWsLOkFjWP44UOna2+8UOmOyfmPcPVrdUe7+auxIrGGxLt9dYN/+cI
 CHw/rfNNUu9cY7HwnEQVYU47VBiabBmq+VDle34fvBGWg3X1RxQVH4z5ZqhtNUSzj2Uoz8KUx2Q
 daINAwHm2yM1uciFk/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX+/TQWowQpGG2
 7hquTK/AoFDMNfWRmMPmv17O8/s4zKhvpudPl5Tr/B0gE9nB06o5nml4a8AvLzXZeQLO+5nsA5Y
 gpvZPY1rumGma4E6i/fE8Q47QICQ3l4=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23efa8 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=TW9wGqM_VwtU34YUd0gA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: xoKmzwdx52mk_3spBKlUDIf_Akmr3UaN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:51, Dmitry Baryshkov wrote:
> The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
> Qualcomm wrapper - is not described, so boards can only use the two
> ChipIdea controllers.
> 
> Describe the wrapper and the DWC3 core together with both of its
> QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
> SuperSpeed PHY at qscratch + 0x30.
> The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
> keeping the XO alive; the SS PHY takes its reference from the pads,
> driven by the PMIC differential XO buffer (diff_clk), matching the
> ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
> GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
> vendor kernel keeps at the nominal corner while USB is active.
> 
> Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
> wrapper. They cannot be children of the flattened DWC3 node, whose
> child nodes describe the USB devices behind it.
> 
> Both PHYs must be described and initialized even for high-speed-only
> use: leaving the SS PHY dead does not just cap the speed, it confuses
> the upstream-facing state machine of at least the TUSB8040A hub on the
> APQ8074 dragonboard, which then connects but never answers enumeration
> in any speed configuration.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
