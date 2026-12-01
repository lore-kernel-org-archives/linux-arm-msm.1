Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123257;
	b=AO/H5FBisoxDtZ7IQxCl4eBkyd8bzSxvQUbiAlm5liu21D5PXyVAe5zvMvZwpCvsUdyR
	 Q8fsJ9WrCvfMWvylgVOxf49k7tscKUNbBdCqCtKqlhqkASH9abFXkaAl0EAaUcffSb3A3
	 7pD7zvHksEgTQr89leHg1cSji3AcWbS6DsFeRbDQU8UnU7TAo7scrR2pFpg+ij7AVkiAW
	 xwzLuTMU46PC2+IQM+r5bfhpJG2nVP33yLIvIfT3iSFdzyuWMRqwQje5HEfNmhULx2t+6
	 YEXgBYcL52+uxx4LBBiRQBtmKh2jD5g00kWw1TD+WGJFU5i05L+H0wMuyKyT/U6wW6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
	b=kWUdFV7yXIFjRpPMQHdWfgaPf/5XSkUOOL2N0rRUG8LJP7PF2wd9ttPOfwNYJ0dBK6nX
	 synh5l6dU8C/aDYElYoY7OwJVM5RNuhjo5syALe3jFG7/VvV9npNmYffrir/MIePWmapg
	 lH2yBnUJtA8y4STkGTKubkskVTm+Xrrt0o1lGfnNQ75YqX8SZ2GpW8NsTXicp8oAvNGtq
	 Kh+CiQa/ca/2UKiRT1+n1xiF69AoR1R8MKMHlNJy72+tWGwHCnzN3Dq02VQix00efkY1J
	 Ik6JlxmjXrfE8FE1YmAZOfS/C6yMb0KR6I9aE/e4aE//P0e/TaEMhgejkhUyKCADKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRpzWsxt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buCDskch;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8757606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8757606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRpzWsxt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buCDskch
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQV2e2127943
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=; b=XRpzWsxtB4ChM3ST
	1AjXZmDVTT+sCkas52JJi7oKz1oOMQVCunpKmzJTffA9sq3WMgXJIsY3P8tKrS5R
	1VAKk8v5u7GO4cKLs2voLEwR98YCoAQqqBP4NYHBaIkUcLjfL862g24mpVRNP5Q9
	RyKPMyTdnVMRAY7VHAesXQbpxBvxGHsif/SekosxuBIy4/KK8PEu4bIZAZeyNi5I
	xwHcFA2OL/GnArYBrnFw8uNLCaar0ROHCaFrzM9ubb9QIKndparg7/EtrsHrV3/n
	28cirutzNZKhME5TV+qTq+AMf8O4SW8ier5J6YO6h/yQ3chhVASBaWT8usshjw9W
	J304uA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32d2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:07:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so9985255a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796123254; x=1796728054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
        b=buCDskchMigUl+agpaVqX4Dq9F9PBt1NC7tO4eiJ765u0zX6SfFR2xKlhTr0cfSYfa
         Xn+fhetMiK5Qpz3q6IDpmdEcF9flJPe7SiT8xnujg5blqLQ2fc79EYCdhG09jg9F/nGB
         W/1xrJN1dMag6QIBfDdIjwwRrcbAb5eRo3216kCewHkLtr/3/EF/3k3c7woUFskLDEWg
         66l5T4ZltGmjZkGzYssnFr1piUxa4N5RKs+JqwB17qVoceIgSJDI2f6naKp4QsV+lvF9
         kxXIca05kdJuYdsdnt9B7ftiP6ixo0XTLOS6NUSLxq7cfkNShE0PpT6/sY7IVB9A1r9l
         7fHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123254; x=1796728054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9pxmJDLK0odQ+Eq+mS+g9msQZPeSYUysHmLhrKhwFU=;
        b=VmllSl69tuKFpbQxdrOAxobXm/VlZvr06aES+BM1HDmQh5dlQN2DVLZCY8OMDkl7Fa
         DieXcBBZexm4v5O3UuZjz3gI3gBMYH7hZn5yJEgs7+kYEcaNwqQ+BuqmfXOCYNmxsF5I
         TOrXccagx2MP+sy+eVouPKZ1lgQF6KV+q3jtxG0B4yw4rh+kBunDh3i87ucj3z7t1BCu
         tE4j2JbNvMqcZAtR7KRTperbRCT2E6PXoTHy5QY8cV0DekmZkbZMhxV2xfOiM0rGOt6t
         QmsZIFNOcykZmvVy/TGRr3aqwnkiCIrEX+tQ183wkyYJBAMVkXFwki6NK61HaC29zxqr
         MU8g==
X-Gm-Message-State: APuU4Z/i2CdZ9SZAmIYow9kJJGntDYBt9C4ipU/aImxJH/9qz7n9Y9hz
	1zufoYdcs1rhsLL7OGb1oUtZ+ljj/rxgURiJZHTAxUkztqdelAIWxVA6pwNiQfousCv6VnvhPim
	jKdTNVsDoCYglIA43Oi4M6qzKlV5V676Epshi+cZR75QK2vXDfn0svbGrfUQag/PhUBTQ
X-Gm-Gg: AZFdTZfseG6KfxtxMWZ9VBiLQajGqBMKlJm8Y4hsjFFPbaP8IVBr80Z+UoahdZoPfkG
	agxXCNySoqfWt7NAEhvJ3PfrS934MjLxyLquJqTdl1yn/Gb7c0fcfiHQG0XphmBH4jTiMGp7Jac
	dSYrzsXQVCGnkrYhC28KIdDtSNttUa8Zkhx1j9gjrOh9xk3tSxW8fUVl/sVcsh6Qdlv6LKrBLqz
	bgU67g8Fd8GGiybHEOHsUQIhNuiHPxqSxWEzS5DjNVVS6rwTDF7T1Xgu7eC6rHJhxUE7xKHQQCM
	N6veuCGT2wCVpJVw7XECvCa7463Q98UK0DljRmB5XJKHjZOHVPR3hIREo7473hWAGFkjC+u0tNQ
	GPwDdNubc7LmS9DRQw7qasQFx88tRKpNcHeZU6V5r0gd7wrb30tU8fUkBxVjByoOGxLN0zYFKQE
	I=
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr33068240a91.18.1796123254505;
        Tue, 01 Dec 2026 03:07:34 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr33068217a91.18.1796123254081;
        Tue, 01 Dec 2026 03:07:34 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm59153567a91.13.2026.12.01.03.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:07:33 -0800 (PST)
Message-ID: <267ff915-0966-42d9-abb6-40730fec29cf@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:37:28 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for
 PLL sourced RCGs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nNyGo_7DqF_gQFQIcRJ-5jclWW4aiRoO
X-Proofpoint-GUID: nNyGo_7DqF_gQFQIcRJ-5jclWW4aiRoO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX42nIvpQzqUGL
 9AUCIclmvq6jY8kEJd//5dxnRacizdi7SclRuzO79bOnb4pkdLs/tOfVefUvIsF0Fsn1KwVjG1f
 wGOp9paDlcfBXSE3FGQ7V1HSnnIb9SivkbFeQUvEpy7Ucz298yTVELbEY0CKxBNKAx27yK/4FfC
 qgXH5iUNYPfkndslEAvSIv2GKxdXVOQyg+2M/k4ab7IAATqYtiOoHPEjZjQeO4ZD1Fbk0+PC9hc
 w/avnjPTNz6eXkvd4EvAQySimMF1Lnqc4AgdoZ5GCJtRmMaq5mNfZNgWzWWjXnAnOOfRZQyZrHA
 s9wLWNtPCEsYKyabLs6Eo9F2Tcp+DaNGDLAUZ3GWsH943E2hiLqK2OAunnMVRtucx8m/4hM2Q7g
 QRRoXr7k7a+vXczFnW2icpWOAA+uYh9dG9PH3a0WcsKSbtehNrLkHww+qphbtP8oD/FeFKWmC4u
 anYNs7akp0jJwQvSQBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX6S1sVlG3wttj
 dttsrGs2422cg/uMfVKtafkehV0ncRrJUkZzRhFDfZhROCAuHR/M5VpVcChBQHtNzKRL/NODrTB
 rsKrYUjDj+UbKnGCk99CvI8CHUzWv6s=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eaa77 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YK93jURMWYL9mPBofB0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010044



On 12/1/2026 2:54 PM, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/camcc-x1e80100.c | 34 +++++++++++++++++-----------------
>  1 file changed, 17 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/clk/qcom/camcc-x1e80100.c b/drivers/clk/qcom/camcc-x1e80100.c
> index 2bfd42904a293255bcc31a239b0078751c444014..b8d66db0bd65f1b5afa26055f093f54d9e566e1f 100644
> --- a/drivers/clk/qcom/camcc-x1e80100.c
> +++ b/drivers/clk/qcom/camcc-x1e80100.c


Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

