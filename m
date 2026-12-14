Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251865;
	b=MJeoue6IRgIRPPsUkfccZzqNb0NEFZ6/ShBBPxrsTzW5/SerCjPFzsNhJMwqp+61yhoa
	 nunggmbks3TH9ZdhXUqWZy7aHfsfb0mFfZDfAXNNLKZQ8x6u3C+c7Pjp19R2b6MyMoa8E
	 nzHZ7D1AMgfPMpRTJ5O7zE3HJIy6+qNwDG90BNg4yddU+IvNnkETNhFj+TYbchxyk15E+
	 sNMntUfiBkuVOy5N+DjmxVSJly5/WXw4wr5F8wgBl3In9HmVMwJlXL6BzhcN3bsjyULXi
	 oj262aPGQW/k9gKF2d50Ao/uuCBzzrfXJXMa4oDBTucwIRUreHwJbhLd0+0CpkvaWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
	b=COMQsrFSWW1Qo/xcy/kVov0lO/Trb/hyIE+kRzYjp5S2cGkdlSKK2KmeFaBMMnOid6OA
	 3k7OjOabsQjb0bGs0SkRkFHHrYCD2xe46tKRzTmzTbWYoanV+og/wydmU8d59Rx2SDqh9
	 lYRcu64TAyfUiD2zEW79FuPBjrpBh8JiFbT33Oxj46fyc5lzSyw9Sroq67h+io7ghLenV
	 +AahHzjfWz83/4J6RsjVHt0rflpzYE50GcJRgFEappKFIizmQEpR+m7JaAU85x1+uX06v
	 D4drnWLw0WXoD77r8A5XcNDmjIpLAnqikWgMoo0ozb6ZE9FqgNCqXOjiOhtlE4l5VBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LQ3QWJ1W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICJvMcr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0CC606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LQ3QWJ1W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICJvMcr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLpZ802705
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4etYVgGBBMpOEp17aQjoM8ka
	qkqNiD8bXqdAWkdejbQ=; b=LQ3QWJ1WjfUvRuU50eFwVG8yk3VIY3xJqAgj704c
	I56qIqGF0byCbecqOZz30aFGxEYyxtExB/+tC3Llm0ufTrYx1nj2RXzzK+eN77rk
	HS9VWmg6C2eZNMzAr0CKM1I5rCdLzDzNkxlvmEE5sg+WBT15SyYzAh2qGZ5vu1wF
	9xoQSH4lvRVP9UEJUCjrb4qXzOwE/UmZKsR+1RwRZmgYMYP6FyoChrh1ZfR904p4
	A9J1//GIFJaAY5vtntk/VX2IatveSRaShiyrlfwKo8buOvBBuD0B7Svl72PoW18y
	r4Um2lmzfTm7te6w3TOXFOpUNIPkIyRvbZLSELTqB6EuAg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgvkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so57390411cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251863; x=1797856663; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
        b=QICJvMcrcVTyyPaOaIUXHR+0EbB6RNUD/hclhNDYKOOX9xI/oErZeu1KUC/pQqlDib
         +Jh8lTXZJLtMIW+x8ittb9izcE4s52Z6wO9s1fAb7zYdThEGA/nREutXp2J8bj3nl/0a
         8e5zhopKFn/qhk6wJcPYTiVdObZ2K9+qdJ/Nv2jMWjodYD3UaQ4XzR8TfhJvW/CRQtZJ
         PlHMi3M7LV3FbigyvFKLeqJjI4XFvTLgQ8fms0FnArZcPyp4u8a9HjiClHj2DJ1sVUaP
         64Hqmads9xHVJe1leZTVlDQTN8c+KVrwk075QDSpvH3/1Fgz+FBFOCsIk70EtfWhq1F5
         4/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251863; x=1797856663;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
        b=uQOc+cyo4MAFRhyq5yN5HuiylRdpQxc8UyLT6+BCWLhdp2BahZ4rtfzq2dxDbGxDDw
         n+i7vGFcQZQ2W+vOEOz+cdEZZcNlFwWn4b8phyWil3R7MqziSM0HztX9ido+vb7Sf7dN
         OV0HHPyvxXncjPx5euICvIcPyuQybVrVet7SgxXdMRj1fIfx1yx7Y2gMnI6K0tijjn75
         +BgTEdV/I7US5YAglsV3FTals15k4vxg6MmO89WpJu1+tr/6OI8VLNljfkudf2EdmKux
         QMz2uRYihONPCy7TxjqL1Tzx0/CplFLnwwv9LufggpsTQoNKBHFU5OPa1t5p6FxKRyUP
         J3ag==
X-Forwarded-Encrypted: i=1; AL+hErHkW7v2msnolqe26T7Iz3gHih7ouM6ydJi2CTBqsqWXK0dm7wg1QruZcOlMhtr6iP1l7dmt5Va2W0jg81z9@vger.kernel.org
X-Gm-Message-State: APuU4Z/NJCayHTV6d9dLE9hkPVi9X7iW2pcB8eMYxV+QSw2tXfHEoNHd
	+l5rpBFAlTxZcKkIDRLxoltlr9wVTnWdtdfO+1fPHHoGK1s6U2EJein7A+xyPpRILBVFImEcEXR
	X+2hlPfirxhU6Td/xg7x5m13cDpMnWWBD4NPTrNFuRNbF5zL9fzbYcMEmR1S5BZnphd5T
X-Gm-Gg: AZFdTZdQVtKnoYyYfeKQNqLcFu/d8NRvd5WiChOs/G6rXetr4wj0kYhAjL2pyrSFrFV
	3nFoyM5gjf5MokGQBx/rhj9Hn7W/kcCPwnScmM06NNJA6bkQXlsnu0skRR/Jh00/gzc26jQQVJt
	b5lfE16NXPYQeYMkNAAELAneFokDek6zvKWue1Tl0OUwMZDFyVYehgxj2jUHVhmLwe6nmeCO0By
	UROgtVPdfyNwrrgFO14l++DMO8UC6dBaf4l1Vfi+INqqxJ03VpeV/QlPwMau2mo++nG57AAw4Hn
	FZdKXUbZa38ypcURU87gc2EiQVo04juHYGqWsnQwcx0ygYPlLdY+7NGU3qy52IxvyGXFbo2utAi
	GZr2V6W/XFVN88ycYoT3rI8F06y5lnxuD93LnaSdB1kOw8ksEzEg4foM9pR6+X54D6K0biscN
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61626251cf.32.1797251862706;
        Mon, 14 Dec 2026 04:37:42 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61625941cf.32.1797251862126;
        Mon, 14 Dec 2026 04:37:42 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd140esm1328985e87.49.2026.12.14.04.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:41 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:39 +0200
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
Subject: Re: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <7nj6gpyegnlc753pfrljqldvu3ql3m6jwyoo3ftxdilgz2iak4@x4m5f3hz6xw2>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3bM5LbidN5kN
 sIg28N4C92BY5hyQbNTB+XLazWC0I4P4hvG8i9VezedRhsaVTZ9zPRUVSP1Nzdx9UvsynyOgWlW
 2vF60uKBsRPcLJDSNeE6xASHFDNiBIGd0LtXA3WiaTNmHu6Sk9CNckSbkmAizixlGIBB5T8Aydf
 FFdgOqWLfUm6UGiUGCVeGZF0i060oeZl3d4zme3/W8EOY0Y893v01/egyi1egB5XGQg7YZsvUqG
 S8NLH+QwQnGQsoKDxumINMbdsH784PfIhYJ0vRmpF9VbSvfckgtByAo36ejqEVKIF7XJtQbNP9q
 dSsKVzx3T75lgCMOdpQomR9peIUhxa0cgLjXsq4wmhWQVyof46bkVFhAk/4Hj05lEElmeVM+LAz
 Z9UJ37GLoelnFLFSJJvZx22NAPlu0Nic+dTzjXEgMmiUNxXFo+O9j0Xrn0ZF2Y7d4EqkE/i0hUP
 SnaSLw7EYdCtHOZ7hwg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe317 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: gesssbaF6XT6Wx0ysGdUoAhBzPe0lB-Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3HHFcLosXI9U
 TZUtLH3xUm2YNizq7aY3liBA96yR/VwQB10/H9ytfkTkQrkbElEK0YZF0jXArcfFQBXQwuLXtQZ
 dTJAF+v2pXgmw8fHGr40wFXeEYWNyfg=
X-Proofpoint-GUID: gesssbaF6XT6Wx0ysGdUoAhBzPe0lB-Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:36, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
