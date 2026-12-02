Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226882;
	b=ipcI9o89zph4UMQNvQMznYG46yq2LGNH0LLnH+TH+AkLUyk6ucOWLiumetZaOLWxUF+N
	 mKhow3iWCGts4W9F6ZirYYGzM60JuDn8bsYRdLXTC70w5/LYFfXZgK6koaUnX74TrgMnY
	 cEwzR6RdXl9DROFyB0QqPbsxMotiMdbwfwLOkKLLz4GUkcu/2GAUefiaeHd0nNk2X3B/F
	 5f0gUnGco1XhHHFYuheTds3NsBzcXd6CPfdOSjV8U+z30icGICEK7GRA8QHg2Clo7fOLL
	 xxXj0qa9tCJxz1XeRRVeuG94rIsyF3NlbAIJ13HUILdMpjnRNvukhRDYSa50sIWRc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
	b=p9dVetfhTl3Uk9ePbnTW4x7t2sEjt2BURgx68gZ3d+zFnioNKFt7yWhs+sOZaqdVkmz3
	 YZ9oU9vhT6VFYtmj/u+LnL2yg+FQcGKfFBnD8RHkEXRGXCjI1XuKGpfOnqI3HAA+qSqFA
	 UrDedHc38w4t71V77qP90D7cgFVXB6LCKdHtmrh1O4YLs7kPUCJINeZKBjdB2O3yytL/J
	 2PZNbPeLjvJYFOPaa0BLTcRpYKYO8efsmO6BE+ITBvNV7UH6IKETwz/29JpBaAMBkMthj
	 QkmV4l8xZWZR/2NgxSL/JV1TZ+bLF/FwOi76e0rFuj7fmfOznWXIbtDNy4vmEyYj2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jkmDMi/1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CABB606A681
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CABB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkmDMi/1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ9pR038472
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=; b=b82BOK2bqh+Hqmon
	G6JwV4BgMZr20adO9qehNL3UXcOgNszSUku9G7uyKY/S16dklR+mkcSwumztVZAe
	UepwWUJZdZ+U/QRKtaw6+SAzRYNuCvm9xTcxuegtnyhcROGfMEL4TNzlBTBL37GI
	opIFwRdByP/1POmMxBhfTCYUX0+vRxDzXZHMHpByjVmyuGuN2wLTbtI8jTM+33eA
	pzG1rZ9mk2rEBp5S0AU2sES2G84VxpAG+0EfnrzmOt5P9RfFS9LF5OPHYnwN2Z2c
	TYIWmvFa5jUf/EWn2CQ0LvunYmmsm7DPU96qlmzFmi46aOGrkfVXD8yiyo6p/DNv
	Ok/rew==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1d5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:54:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-945e8a244bfso147790385a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226880; x=1796831680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=jkmDMi/1gRReZ9cbGwW0M2Plqfacu/uglzkF8Cx1pLgnUqnSgd0/qzIygE8yijqXAA
         hk+atSq8mE33pQlphnnc10QfZGpcdcqE7641yChcvxVtIXKXMLJ8FyarGkC/xYcOyTKH
         3Ui/P/RraHs8+qm5/zmIkmZBRMU2q3PtNznb4/R1sS8DcsDV1bc8Kvb8fuN+zbUVxWPc
         4tDPb6bTdZO7XxQo2GnEcg8sxK0VOSZd1kZtixOOLQqKA0xZbJBXYiFzg2zUkCKcTARK
         jL/DXh+LM4HqVMrF3UqbxNVAUHlfA2snGoAcfw77yyO+fCY+KLcADDjJcYj1lGiqZ/RM
         HFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226880; x=1796831680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=qLwAXq57/KwcOMoxCllOCaBTyDGjnHH5NbNgrTYqlZf9vxQ50RQpLbECfq9aQYi5pI
         90WH3AZ2t+4k0QSvlAF8enIjSdXrgNogTvu4yxo+49fD6RaXHofYpBWWs0c9s8vLpGBX
         wGdVzFijRLK+eU6yAGifW7HlNSp9xQrCpTPLGEdJIXcIFlggbxVb9ZUadnlQoWcXeu9r
         ljifREbO6/tj7JfDgeWuQjy8lpB8wHgd5IDw00UBd23yR1OYnGezK94ktB02aNdE+J0t
         Fkc0XGDSU+9CQkVNFMSqmJ48x1OE1z0XNzAUYm3V/IR43W2gZnzSD1acDGiLUVKGQq6R
         14Cg==
X-Forwarded-Encrypted: i=1; AL+hErGHpK0R19HnqOffNxcFdFl4ZCig2CtUqXsvH0m8/EyZNAALTjhy+OZOZVCWDiXDRFcWnMAaUoWvqRt3lm01@vger.kernel.org
X-Gm-Message-State: APuU4Z/S1AHRWfnwFzyCiVIWvfYpSvquZp+lCt0GR2ng4LrJwMkew2eh
	YYehtAkeCsZseBGW6gGtFpgE27yVKWmr5bd9Bkb5cqjEw6WZUL7OdsBuTCgQT636b2OdY0xtFuR
	2D07e4gEDf9L7B1eOJH54N8gvL6xtTmTVT4hpyJP1BOwlkB98UVKBBpcupwRtkFaKmcKo
X-Gm-Gg: AZFdTZd2Sf3vW3jPunWNTSyPw5vC58jIBIvNqnRhNwed9NA4LRnGDYs55+luOea9AtA
	BXhsPiQXyH6pzvhyMyy93DT8sJvdNpZcZGnQdaG5Nyl/E743hMqhaFRCCeWH39ZxSGK3Y/E9mkx
	bmsFjKNPVLWWC9Vg1riC/e2qkMNvNW92HdIk9ro/fKvaJpjzRogdVIkEP7+Obt1jr7aY/Sws3QM
	bln9jsfCJV/Yl/JtC28eRHKZj6Kpgqc7Tcz8vDpERefGVyH3Vo+1pWgNzASikQ+tjTanmHjqC6X
	j7HZgnfmpTvP1Qvb8/vdG0Djynq6n1DNShu/SIUFIEdmbsFeb58PsN/Wz9dIuIAeuqQvAL8v8GF
	Brvi/sO1tWkAxo8vmOWhcX+UrxvTKT10GDdr9eUYMGGX7g6GT6IkQmduG8vTGhVlD+lJOvA==
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210893085a.1.1796226880465;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210888085a.1.1796226879973;
        Wed, 02 Dec 2026 07:54:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm16416701a12.18.2026.12.02.07.54.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:54:38 -0800 (PST)
Message-ID: <d0c790ce-defc-4f5a-b443-332c136f4d01@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:54:36 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Use retention for USB power
 domains
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b103f41 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=EVpmFBKafh4NfMgf9iQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: FjwZM1ugqF0OGp_a_T2BQOqj8kX-UwHr
X-Proofpoint-ORIG-GUID: FjwZM1ugqF0OGp_a_T2BQOqj8kX-UwHr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXxIsBXndFYgkP
 pQgqQOf86u2RoLf0DEK2l6QQzFXeBcsHK55MpvknKs/zL3bHvm/qQUpZUHA/n2qjZ/CbFOXaMfV
 p7ffVsu0D3lMUqb9xxK7NSBepA7Uy70=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX9MnCQVUYmeN3
 xPAl6fGkQsdSl+3YW4XS8bBoZOYvnA+WOcAmDBmNuD6CnD3AFXBF8nUtOnbgb9+XKWUgfW/5+/+
 KOqYimfNAT1nk9erMs1hjbFAY7rVg3ujeR8H82IzSHu4mC9CzrdVZH9SgcuGPY5ISfENeH6fAAB
 joOg0nbBvTuMU4J80zn9cnHx9m8PG3+0jKKkYE68IaEII2NsLykDu0PLY+RAhYXf70FzjA7+ufq
 EKmmrsWK7Nqp0I0NLZlvf1ozd2SQjvwSEulI0Ybdlh5qOLQJwlnoRK0TOi6FOyuJkKrydGsHCqP
 XiTmu4dP9tr1FrMx7JVgpqz6fDpijC6kNlzpDJFKtRIgUIxTekaDMI5egamE9R0sGUxObdB6zg6
 bRZb020gDNuTRsxhiTnCZyUaYOrCCucncdQ2GfLud9w3lLHYeI362n9zikP1o+qufc1FAK3WA3Q
 aEJua6ofIHpHoNFEAgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/17/26 6:08 PM, Akash Kumar wrote:
> The USB subsystem does not expect to lose its state on suspend:
> 
>   xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS 0x401, Reinit
>   usb usb1: root hub lost power or was reset
> 
> To maintain state during suspend, the relevant GDSCs need to stay in
> retention mode, like they do on other similar SoCs. Change the mode to
> PWRSTS_RET_ON to fix.
> 
> Fixes: 01cf3e27824d ("clk: qcom: Add Global clock controller support on Qualcomm Shikra SoC")
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

As a workaround:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
