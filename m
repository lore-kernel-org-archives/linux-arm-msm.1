Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251908;
	b=oQOwhh3D7n5+ltivL9vBJ0NYbfJ4zFv99V6L7rf18XgOWybtSxq/8vi79kU0gF2El2hH
	 0adygvZOhvkZiGKex908OY2/qT7/K4r7bC/z263flTLTdzHSmK6ZcUNONFtzJUlLHKV9V
	 7p9jlfF/gS4kMHjBqA0BVnKKav5X1ADF7Nuf0eqyqp0kMjhRfFhYaQyH7YxSCiKD4Hv38
	 ul6t6tGxL4q9hTqivAuvdIbqV9KhIWXCq0mm2vYHsvNm5voq9tb0lNXnU+r4xlMs3Ub19
	 ZUUGhWnFCGNa0gOYgs7IZJ/86fFLgY73fBVDf+Ha0W6yUsKcuWtv7p9G50BL0mYwK2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
	b=hD96hidKuyZr47H4Y2JHkSVt+F1SNyr77Iqm+WxEQCHFVoCJgPIzf/gbzWb7gyT41Ap6
	 IuLc2D+w9wHpDQT2b4Qi2uWdS5jA8u6OrTQDeKOYakff6Yx9fydhvXeWidB71jrEHTaIe
	 W3PJkedEdfCTtJ16DnzgGqmWV98OwACRN9g8P+yFpFfsEFxZINRDFHFmh9MVyeGsEIO2P
	 r7spGj3AZ1s+QmqneiQsY0yniIMJfwTQZdu/zIjOEZwjV2VxKmlMklQI7/IT/ROUSTHrg
	 k18D3NcwpmzXN99s1gQBF+JgVTPvo02JdCBt/zIniyxIGQSGLNLKzLQS7fdjFrkwBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnlAM1BR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jR5+poqp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF4F606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF4F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnlAM1BR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jR5+poqp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLVA3307670
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bJO0SKCtF5qAZcjqtZFgiNdh
	bUWeW8C9/zLOkdO/mSk=; b=cnlAM1BRISKV5fuJEy9N79+H05aNS7U8SnFmFTmT
	QrLdZ+p2yYm1N1cteX0XKCxSwcrg3RdFjfIdKHDbeT22cZzI7DqDWLabYOD5uN5R
	voWkJeJey/bAJHrYg9mjQTQgx2csVoGOqii/w1vAzdg9VQRGJI4CwTtsD2Lwa+Y/
	/xrBoTonJnaaUWAT+xrnlNW6ppZ5GpMfRLzYrVXHGWDakRpZI5yvDC0M0veBVJzm
	i3MCBjng1UxGl/3rvz+ywZ3NWMMUdVG4pEqOw33nUnpb4CrHWce/vZYAziMr9YnS
	7XiPNOIQw/o9/ELdnXwVK5/18L9BEWCtitQAnuyXemzqlQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98tbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536720195ebso59426711cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251906; x=1797856706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
        b=jR5+poqp5ipjFSTVzUuvIW8vUpLA6JC9wjXcdHt7Ifroruac6t3REXftiUO5iMQDKl
         Ekdx/FeRr38RVYxGIdCzftABDfyAGZKRkg6JuezIAILEAEja1FT6e2kS7zXtPhw25yRW
         LQLaLEHzn+8d844KGKn5GDzCyWRYppJJdvQIzfpX5Hn3VT986fAEsWt9xgWkrk22ACc+
         8oFsNJ3OIXWz/Zc8K1IMOw6zpyTnuHxUsb/ToPGVi0/VZf5FJyvNktFiVmInt2Cus9th
         VeIbpFY4EnYVhBl8hv+GUO4mpdNxGuquvkhErS7HlCK8Oitwztl3awjrF7nvmhQE/efP
         NehA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251906; x=1797856706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
        b=xwZLfzE+0A2T2iHKX5F2WdONiwnMqhnSelAhTJLIb/kDLUOak+E/HE/OSYBibTR/f2
         r2fKuU40D+40+Nndq0Ofj63vgoPKWwaBT7DG9+y/r0r9qEvyCuknHFkhCWRpVfvKb8qh
         +DvZWeaCZhYDR8osf/6RXE3K6csntSsFtqGGnu84ZdDJF1vppGAgVciZv1Y3vkfLp+Hm
         L92/8tJ1Pf5QH4Alg0A9/r3oAmgT58Hygze9huDUHz0RKIBkuuUkgTvkavq8tFJAVQ3Z
         /1f4MHjCTiurgZUD8b7ycQwaIjV45RnmD7rzJiJW4P125PvahSVRpUpbfnxW6LuTlsBM
         hhvQ==
X-Forwarded-Encrypted: i=1; AL+hErEv2Sb5gbtB3KBL5TUXOQNvjQNsDbb0AToO/CL2ZupoW5mkNwp4OvSPbAqlfG9mLcs9KlOMvW8FHPV+bWRi@vger.kernel.org
X-Gm-Message-State: APuU4Z/OiKG9XlypIOoCjYHdlhQVnRxwXdehXx/SNHPQV9XlU3VweHY/
	C+5x7ALF8gZhyZVhiHHfzARqY/3fePBW0TBqnakPVjjrW10s5DNNXcl4uKLmDGOksQToz8EUkc7
	cGjzwMCRR6gl3p8/fSeOmw5z88JjKNtV0GHQ8TW4CfQ6APQR35vA0JX6dA0wpsOKjotU/
X-Gm-Gg: AZFdTZdOfNA38S6J/St7fdwfka3nt4ZoSHcLpyE1sxznKiEV6ZMXHmgVw1euh81jwEn
	Y0Y/bkZECg+bYzcgKr7kkZXwInIOwBb6FPVUH0fXiasTBOMV82utcCcPmvulhUx1Ee/p7BjP55Y
	kUPa+/g2kdZP3j2zzBGlKiR+8o6oFU2zipDT0LEfrYS7z+OUNTFQdxrGC5X7yv1/VAMcP3aAfBf
	pgQjHJz4xUCvR6ASlYoBVHVaSXXTiJin4649KSFD2q6b23IGsSdDpgpzhrB/qHdKkdRGOcP9cg2
	ZnwZ+T9gEVrcIOns43MxVAx90weADFtQv8Si99mGT7prDFMgKuoSLh+xSYd9djbaBaDZYuBeEzo
	4m1dx+odKzXSZR2Kl1ShMR4G++0MV587YApQRgcmh/q0y+5w+f0qaB151jUPezhCGr1yDpUOZ
X-Received: by 2002:ac8:5e51:0:b0:55e:2f20:a993 with SMTP id d75a77b69052e-55ea9dfbf2emr132025391cf.49.1797251905681;
        Mon, 14 Dec 2026 04:38:25 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55e:2f20:a993 with SMTP id d75a77b69052e-55ea9dfbf2emr132025101cf.49.1797251905078;
        Mon, 14 Dec 2026 04:38:25 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm172491466b.50.2026.12.14.04.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:22 +0200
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
Subject: Re: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <ccys442bc6nhn264e2x26ekhdbe2kgfrxrw4tjkuyrpfbf5eje@e5p6pdfjtlrn>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe342 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=S5PiqWD8mzybs5rDPlMA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 7g-tndQ_s0GXEG8BhNWUdxF7hycFesDQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX88eJUznrdZ/w
 18zEP4w6sbPJ4/ckZlfQhfZW6zD3YuNobR0eAuRJT7yNa+PeaOgVOBkGbEHXpZNA2VuShgZcjSx
 g0O6dnGTPIkowwQ/JJW4w+xfEQcinMLkJgUKkmCYtEVDE1tgnO/2yajJEmP8sqdzdVj6TCaW54T
 ujI3ZrsxmiYoINkfXqFdsaSe/T9JeObgp1Bhjs2cFBAOiPfa/hFm38epRLxxHEzvp2BRN0XYYJ+
 cL59NupIdQnTOGPhbUYPyMRedZeYGrYWIOY0XdzLdc2j4XI+CGmiFZgfktRH4D6pY0thewckTfX
 kSE6q22fFQOTFnnGsXc7mHjoIIJuanC2R5UhI11TuNn4CxOciYN8Dit6d1TzXtCyPBWi8czPsRm
 ASZGMWTg7QyuEsGHs53p+SUfuJn3grqm8FzrZJSP32W+YKo+5+LcwXvsEMUxY1ltpWObseAaGaW
 Evzz6Ql+tTs7UeYfTrg==
X-Proofpoint-ORIG-GUID: 7g-tndQ_s0GXEG8BhNWUdxF7hycFesDQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/rwVvF5tYVgk
 Cltxjw0GPxn7R5RcjqfLsQ2BxQYYQGjbWIPauFDH/38GltfIeO3YlCpZM/0kSdAFhsJs8bz6I1u
 pEgwFpLW70Ifi65jufIR3VbYX2B7jgo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:39, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
