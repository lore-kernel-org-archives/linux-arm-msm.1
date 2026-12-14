Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251757;
	b=oVozotlj9mXFAgw9CYYtyj00fmRt0dtw9p6DSl/rWMFjnKhbdkGFm6C5TpNFKAlpU5t3
	 kRphHmYpZ7k8LDODkChVF3Ena/Tevz+gtPu28FPtzt0o87LrlOQuQjySqFnJtmhDqa0cV
	 9ifj3gG6kDTdv8Alcn+E7xEXT3/PXZa2LYwvomq2VXnNHks88Vbe8waUJQCsqZvEDnRN2
	 AiO4WPdWaqZqvIIHlSDboZRROBIKO2wiMia3yA6QLUDt/6sEDYQ+SEBwraAVgZX9sJxAH
	 bvfi4BPwooajQVWfvyB70aXFUKyhElDRfYOrxL4zb2+AVMykPCPktRc+dceK4zcFwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
	b=MaRUx2VaSqSfELehSxrz8mgXUhw9pYsyupw403X9h5Zdel8cGv/8wBD7WougD3XaAOBY
	 E+AAuPAsNBCi4aFlUM3MJXL8+M+dmDgXnuUQczgvd8ubgmxvWRKtw5fvfQnwmov+SS9Lt
	 oDZmVE3apS0QXYdEAs+YYdDqkpwd3KTOpdcAB+eWvzkpITmvF0z/rTVDRoLUpWRFQtmOK
	 RI1iPBQ6DlXOt0ZdWI26S0y+ebNGV72g9f6CJ0clqeuBDaKuSxdIGeFC4Gm+YsHQfhj0o
	 vZ2s1sKpm843y4aSG+Wop64rMBl+KGJzq6hvv+jnQkIgGrLzLjq3HnvnU8Wzf+izVIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bhq0Eb88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUBkX4SL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F64606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bhq0Eb88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUBkX4SL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHY3m1966680
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gid/cR4oHElOW8PpN5OhwSXh
	5cZ5DxSyZ9QxCgdeL8s=; b=Bhq0Eb887Vk5SDNykt/Oxp0shsLi3BBEEwjMt+aw
	YOpONdsHs+MtM2NZG4wQ1ASBqSokh3D0MjAVul8VJmSHsC2xU5or0L+tjm3oeIWI
	jKVdGh11DllOkXsu4MqVjKwOCpriFfeIyG68HNqYGNFBWylIdfPJXMXgDL2Vs0Hc
	3+MF1mXuiB4ZOhr16SDfhq7u7Q7uMDhrRBMAr6oVlufXhBwZccUpRk71pLPUEV0e
	B4z0G2/nXyobxD46zNY34VYPjLUqJbGJUzyJKgFSXMhuFSJKivjvMMz/r26TtQvr
	GQUiKcsKrdbCyHibPhQrSGyp96FxIY+D4QlhL7O45Qdp+Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8qe7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso40277101cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251755; x=1797856555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
        b=cUBkX4SLUn0BLVMl4KodrSef3AJZhZ5y0NCkPxRf3pLeNDRM+Tqt6LHtgg0qvAmWIw
         ISqbi6gVpVYpcqX0wUfy1nZGj6JBFpz2W/nXlneaa31GQHWDZYcL7fk7Y9IekBfHsR6e
         8Bv2gIuhg7CbNwV4sEAmx9H9faBr9zkZO+xSsTTd0xQoaPBIGtSHlgAHfDwIqecCNfgg
         fwkJC1D/2HKx81NSkKfpCvd+2jpswowDk0eDcWn5yKrmqolkIs5OfxZF1p/E6j2Y6CbU
         kk+m6/3G0l6ROP/VYu//jYFk71s6dntBt0vTNN/F0bwIkRRcLaDqDKICLoUsQB2kJHp0
         Lflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251755; x=1797856555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
        b=Ldgjnhs7XYEpO5mYiYjyBsrpWduYrM3HIYAPJQGGTbgYPwGkWUtLmyfpuF9DKtixSJ
         jp0/vFTg9E2pbX0WD2SCnytFcjbMHJQatomU3uVfaZLfqhb0d08QjBqV0e3bKWR43qWX
         KYH8G1o9YmtLcSlfahfjMCmD+ZWRxHmkrX1XJ4ybtSerCmXwKMbdB/pcC8raiS5OWU49
         eXU6xFh5fzZRWZbBpmgRx87TXOYXf/JW+uh2QQxRfSQArzgFqm+ic9HXgYQsHVgVyzFi
         Z1kOQRfj0EWQvmVYX3dYmQGwMVqIZPi1tLlLRUOVRHVXH3UFhjOkNiccsKxVHTeCB0tg
         yDIA==
X-Forwarded-Encrypted: i=1; AL+hErHCepVjJzdKpziHOqQCRHpE1E66YzWryU/0nobtc+PqtCcWCcXnfTJJ2F+PYA5xtfjUzVEjBomBkFd7lXXS@vger.kernel.org
X-Gm-Message-State: APuU4Z/GIP6MNuRvG5vcRIhZmTcpdVj/Cps2RiJlwMRMrkYgC1nSuDtJ
	eAEtMdCVc3IdT3f6jAgFqY+ef9J95w56/wKF3ra0dZBVtHqxwLS1gq6ER78A8PszcKBiD1D6Bwu
	uKzCs1bIZqTly2mqGoijdOzO6jwXC2rW5nlnBOFuI9kw3Xr1eFNtdlDkWupFnIn0EaF7k
X-Gm-Gg: AZFdTZfa0G4xNmtsx5xtIKEqqV2WHgyDAZUOos1LM7E8b1mn/WbbM3wJUb3CpK1bHRo
	kxl+uMfd8TRFJlSNZbRQZya+wScBOyhzUfp60UpaF+CQ4Wlc7Dqq6k3kZlfSVtR4QX/akjxYQRP
	B/nzWafttKT6BDkRx9h9SRvVLXJg4qVwTo8FTTxC2N1l0Q9z7v9bbRMtgKBRDebfmGSIKvqstOE
	yjWXSz5Aya0t0+UUiGpH6bArJ8dpNiAoMJ3Y8N+SfvRPMAb/wNBCfkYM4lMgxb6dQw0RBe/IaRl
	l35D64nQihzBGbNrUCqBxnAIwTTHPRzOc5zw9+WFolAizY1mmo5Ey47Vmb6QMW0sgTfuBV9QbEw
	l4K2F1UBILMFIABaX/1w8O5hEA2yimRY+EvxxXUqf3PCdRQPsbBqXYwtryv6MCObuQMy3fS/T
X-Received: by 2002:a05:622a:1210:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55eab5e0de2mr118024631cf.69.1797251754625;
        Mon, 14 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:622a:1210:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55eab5e0de2mr118024021cf.69.1797251753942;
        Mon, 14 Dec 2026 04:35:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10074571f8f.27.2026.12.14.04.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:51 +0200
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
Subject: Re: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <dpwmixz6s6idkbi43xerwq3wgnzgt5fi3225gp3c6y4riwghs6@5tax3x74i2kw>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfXwg+2J8Sk8WJO
 jUPgAc9sF+zxAl9SaKtFQWpTE8ABolsqzqlscxNqh2wWHl3bP7FnpL1TN/HJo51amXJn04bGmME
 K20PKYlbfpjd3AGYwhUrvvhl+l60HEbh6gu2JA7hxZi/yLX/qHuMnlAhrieoovbL0ztPhszuGmD
 jb0W53VmKofkMThZLaWEgPJHFQhjcMFwgqffRp1lqkOeGNcs8aKn9SqAFIF6jMzZmnT5PE6vN55
 IT7s1Bc2Vuv4+/NaJyK+g5uBlFcQ83Qs6PtpJ4dIqEkI+60g+xH4ki7dZGVsVi2WwcvzWNP8Ebs
 F4cx8pTERGPFU5j2eVBkIcxyiWx87+JhbsxAbT01eQ41lH6te5n+RSybKTdfLsHTPbjDSBy0ReX
 ZcukQA2Q+GEyR3+qhpytJTazLV8vCMujT8YzwKh6mFJeseScmYpjkNJSzCNkzeIJuntebXTB2rF
 0VLgM8QjCIrC5Pfg2vg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe2ab cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 5Xu3V_LG3zL0qUZsJXa6okSITMLVDWfc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX4MhTKFWU/L86
 ISPi7tDVpQHj+RJ8vWkPcY+fk0AFW+eYjqtHlkOmvhZYBrydKklkQQEexywpQchsXuoGMWqJhNj
 pk1JmhBK+HNYH3LoLNPEbZ+gzCmeEhk=
X-Proofpoint-GUID: 5Xu3V_LG3zL0qUZsJXa6okSITMLVDWfc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140049

On 26-12-13 15:54:30, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
