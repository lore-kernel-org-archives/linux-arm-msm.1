Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251822;
	b=WGi3KFjBGjxUs17cXN2xHpR7Y/klnU0G2kcEadwl2S9Ky0oRa1PjOV3KCfH0Aguj0Ey7
	 CB9ytgimUh3ekCC2JLV8LWkX8khZn2+GxrOyebwDG/uAjCjfZIfYjlHLZk/GZ+x+dCYo5
	 ELrvh5hCrBhjpxVZUBXDEfzoZtsRshDTd5xedm+GtrW4h2VQKWBCgJCoPp7debU/gV5qw
	 5eBg3sd166wxamHdlMZNi1WZCErUXwqw3qyMgJ1odVT3pYykENkz3kJr9JN0soEg/kSCE
	 93a11AcS+wzDjWn2ftdFGhu7ptuRZX0mSny84MzgCGVMjAnwNYuYzECpvIl3EBu1OZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
	b=djnr4DI8iYe7Ib9IZBJ4u7fkSBWbWucaqU0vJWzFWno5fY6MU5z1qp95ZPvOmjm0igij
	 y/J8TNdcmsG40rseb7mGKKA1Et64GjxkrQh6XTVRRriZXToql/ckBSTmuxAu2ZSe0dmMH
	 YhHsP8QTSNX8DEcMe3WAskFoFZ3idGuC1W8fQc65UR/dtgEVwiNcKuKq/wpiKQxX8eryi
	 hrnVAhnufVFvETWpA4auG6ESPKrEbH8ml0ow6TAZ5CMtrC6gHgnOIache8Tj0KIEJRqKD
	 3d2qI8NoCNHSdeUvaeAJYJC72huwGA/l1nTKesgPSKooJ03xLz7xY1Q4a+UAj2CroRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dp82Xf76;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVLlG+2i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0D1606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dp82Xf76;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVLlG+2i
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHL1C3927300
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2xuCsuF7vltBm0do+qUPWEcB
	SWKddgIoYz/nsR129jI=; b=dp82Xf76LTaEWMDd71akcWC9tPckGU9IWi/NSW+d
	ddxmQ8gocsLpb4HKjju/TSPetoAYg/LAGDRX+eHM6MwvH1cnw2yKRNPdFOCAwGUe
	s/ZJVyuH0LO5lWw9+WBoTAP1AR6E5a9levIji2NWcRRhNNz5+jVPG1WWjWYrYl9J
	uIwujkLB4e651K/0VwwfmZ6GuwHd649ZkPPWc4/lIttsIQX5hJwTolwjDga+YoIq
	qxv2usd0HdYKteHYAmXhlFqAMGfoQ3MToC/i027xvmFesJrTZH1ymjvb2BOLSIla
	Cb4aUD38ZZLValT4GXqI1I3A1/njWJNzoFm/932vulR0Rg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgftb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so80269051cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251820; x=1797856620; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
        b=AVLlG+2iQf6kTHoSJEYVXw42dObXluD6Rk082DMu4goLWsvqn4fx+k2FgDjvJO76k3
         c56txWH2fCv86Zq/6iTuMqSu2DA+78Cx7qqkS+/FZeoVr0ZRLqKnztG1Sxrp2NNDEQB3
         QFl1B2u+trmyyeZXQSzkqSxviqTgI49CAHOEzyVqjLVASdribGd+XF3YstG1LonsehTw
         pebnzIiqXFP9RCl9tVSIdZ/QgGOL+XEQYZO4jbIqgP+NHbpv+Buj5Ch53/h6k9WdA401
         FtGHHoVMnTyBdUpnqm27Ixw2Px6WrJYvml1DZrpdzWNpYwtLvDvtjK8erziCABIv6kPP
         lLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251820; x=1797856620;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
        b=lH3s3syh8ZBuvtzwBHppSVFVLXIAnDW+cVtxTN732QdxJZJEDPA/g7sCLJtG0X9eDh
         YrMvEdllne1FLBRnErTP+TbLfjxt1cCxL/kch0kni9D5qbMqqcCxaAPA2y7iWifknx7o
         4qLQ262bBteNcRxVgi01cA5L8Xlf0SyCz1iMM5JKoUaDwsgiedo9cLd2SGTcYi5j0Pih
         5jp5uiXiiqupyTSXmCsMpmxzDzJn9S5bWBjH8Ac9EBVjJroNAMsHA/ZeZ8gH1ZTh2Qw7
         cgXW7X43dEml08xcZjtl0Jloni5HvYQhe7t6kUyHUlMxbLQwnM1QvlEVBNdkmuQt9lAw
         6VGg==
X-Forwarded-Encrypted: i=1; AL+hErE/cXhrX1PnEyaFKHqvmjjAFVPVqexDNvYOp3rUFutwKTCswndq9EyUlKicLNa9zo1yqjxfvt/ZaZ+Fuxqy@vger.kernel.org
X-Gm-Message-State: APuU4Z/6WCKkVveHl1PkstbennOgglLg37Jmw5MKpedhvaca05moKs22
	QNzyMUg7vHPT9WxYmUEfMSxjsen8ybMvzRDEcnC8r/ednbVDwaRLjRwsMCFDGp4dOHhjaRDcDzE
	lw/ilgip/J3VZi3VNK0nwk1jsbMuiNPj+pxD/U2My+TOblm/DrmAwzg9Hhn30bOdcypXV
X-Gm-Gg: AZFdTZdCG2vO+J9X4W8N/hZHmun2fU1RZDrZP3pprPCPHdT6PCcf+MT2W72+qNOGjft
	n+kV3qk8h6kOeNTJkCHf3I6Qqi2IuWe211+48BqbCjMiB9Kx7fTJcW/RsKmUHzBUzGP4htb+1Gn
	wOQvMyYDTHAa3SbPzRpGGjw5fsI3qZFbDL7+lqDU68qXOUVF4P+DYMynhmCR3OsXQ3WYnciGtm7
	3KeF+WWT2g/oldHzStWvRSRQYZX0qe2pGNMabbUxsqSKonq/qTUxaPrSQ7q6SD42y9NfzUnf3me
	+OjJ8ZhVXwnYKcdiOu5rms1LyCfBhtCqCQhkBjbITthqwQra3IWQm9MOx4qVOKxRBvULmbZXp0p
	HwMr3sQJl0PVu7SAxjt3bZwAC95obRV+4fHY5KpPIoNX6Ttr1SQAvtzNXnxEGFaW3sTvf5S4E
X-Received: by 2002:a05:622a:178a:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-55eaf7e9187mr110516621cf.69.1797251819981;
        Mon, 14 Dec 2026 04:36:59 -0800 (PST)
X-Received: by 2002:a05:622a:178a:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-55eaf7e9187mr110516341cf.69.1797251819416;
        Mon, 14 Dec 2026 04:36:59 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm361660485e9.8.2026.12.14.04.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:58 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <tyq2ws263okbo3i2y6sigufvdgiatvppel4gy2rmmzu237wcaa@fjjitd6sylwm>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: dNDRzaKuRyI0ze1dtphWXvh99HrTkQZi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/ecW55o726n9
 XnL7IUJRSw159ZLn6h1uJt4aHhdGYkk3lhPsazKPHh6NpbjF99naWJAcv83sMDodhapIYe4gtC2
 nLyWxOdmjLaGXgjGD4b88+5+dZGpGK47wFr4OcjQx2+llZWIyG2Ht//mtfYeUXeQuIzEQpt1nca
 PF519K250jeBTtUMMw0Fw1DUtKqwox5C41vnsa+/hCEXYxjMVTbAAJpfE5cqydntvodf7m9+lur
 /cT4JkvteLBYnRyaM5G8GWo43yBLRWdyWCS3ZuGeHzx3ljiNFXhaGwhdxO4ZZv3FOdhHn3OBUeg
 laup3FDxSimaDU5i1VAKsufiFGK96vkU9XEL/XnUxeHnlLqpugToxTCaN3KWwmwm9TqoT4gbAiN
 0sAN6IzAx4AgV7lbc+/5UKBCAecIu7xCH5RzYrF1qAUKQTOcNJN2EoECbqUV2PWuZ7inryNt7d1
 4iqHto7iBsOk4uRGRkA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe2ed cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: dNDRzaKuRyI0ze1dtphWXvh99HrTkQZi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXy2+JXKvUiEVO
 UyaCPuZQFCMjfIY+gC/wrhqp8txpwnvsTvoNwRY4jkfLFpDqMHR0CGL2KLSzj058oNKPGfaJ+Vg
 jizhKtdxoCWXCCakhvhmSQ4ICtwZFM0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:34, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
> Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
