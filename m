Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417793;
	b=CubxiPAHLauUUP+RtI3QSz3b6AJmJHBH3oqPSgn8EpH5nHXeG9yNpxSVV84SYVCi1mH4
	 ZvP8iDRN8IdAVLA/eZrMnIxZliBsfPFL88HlPBsKAUoruKFro1iaDC2NTeItfbJ6Q/8ql
	 VhQ+7/YdsvjVL6fGtfZKNa1sO1nD3ZV7pHQR8UX2BBtyN5+Tk8kFI/rV1Pdd/b2BbeBtj
	 ZpoXa61t2MGXIyhUE6wJXbdx0KM6Q4gcBmuexOejKTMN5fyfPI95PrwEvrR/yH6cFL0FN
	 1rHNOBWQHs4LjqD3gJwNWxH4Gb0ldr3FX+fanyvGl9S5CvKZbDAz2CUBKNoNxaZfdbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
	b=pUbO5v9MH1jiAjKR4T5bU5liEn07qIk4pHy4CQ7ImeCksa8t7Xtid7GBJzH1m/FpnYyM
	 XfFjUWQZr29Ba7RPLGbKmrgSS55n+k16pvJrP9YFlRv8GWV6IfvJ7WBuorEvrF45A4fZd
	 l6Ul9uqgazCRCtTZdn3FWW7/yBgWO7zD3CPPzgBfyDAfxwMNRKtrVZ7QoKu1SJI8IJDnE
	 cp5y4ehYSkdSFFF6DHdOx1SWtJ+2Mwf/ecaGqEPDc7kPzcEAmI/pQrzFJSAyVe0+wfQR/
	 rRWsP3TvSJrf9G6dPy+ebeiyXT923Mvrp4EuTwYrGrYCbcvm59qJefqRdYFRjAR9pNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBUekLc8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0625606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0625606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBUekLc8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9Jw3805348
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:43:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=; b=ZYLTssuErVi9eDqS
	1W96CYZhBLOZ1W9J7WWGYXvIgH6N8kSN5ku7vqzX65JE/MYr2NPQTMkqVPXxrOvv
	Orp7NR4nmzp8apAFxTPr3igVT55e5J4fG6I4XtyggH04sEwylcObi2WfP24KkAJg
	fhkZEyC96F4wpcw+lD+5mWb28x8xASnObLqH+wwxDQ+GoaFPsUAvFcuGP2J6uPA1
	lwUPm82Y1AINsYOOQ0zgDZPzcsIAo4GlgdBGNUB+MOYX6HYNqe9jMmOiw4YUs56S
	QyVV1IO9ACI77IwBFVloTlwV/kkb55xRGebKy4NhlDTV11oL3GA75kPucVFtfBsn
	EOHG/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2689-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:43:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56033a7dc23so2165891cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417791; x=1798022591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=TBUekLc8IHAjw/xwfEDrO8j7u3WNWealW+1SwJJ7XqkMjHXuQzVs3mMHyoMHXfr9Kx
         tjeCw9tQEdUvCPp8q0TU8vG/ajDEQbvsPv8dSiPTxqIV6lOJRaIe2v2bsiGDI7Fw0f7I
         3CivCqqkLS7T6ubNlfVd3zVZVMT9hflbcC1JsFhQ2lB6Kr12BdBrAoFda1NHhFT397lS
         P7ujD3cqa/liZhbGkk5dx+f6hQMhpwunUnN+U26Tu6ronQsYLxCYINNCvRwO+1vx7qoT
         AChx6gnri1UzEY8BRNTRuDbPOQ/vwePeEyxOrbiY8Czn/BuB0Jn+SloMHVmHPeJOoZbF
         bbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417791; x=1798022591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=hXbjYrFGFSWDNuRN+cznb8UFSii66PhoQgmSSigk5xhiKxQd0Y9O9QuG4lo84po5yu
         HWbSy9Ndi36GOZVp+ZAZmODIV0PDYXRiWd7Cq9cHxdSHML9aDDI6rg4tx/ajdIg1Vi7r
         h1cF8xOvtBGs98f9QLRTB+COZf364qDFLNrDlZQK24s2vFVuuhE13kVRhc8esMIX1VaW
         dlw9QtTYrIxZXI2G5nqqKYQd3gL7YNG7k1dzVxwaXr42V4ADyQTucDvvPlJF62n73X6Y
         4rq1WgwgCj543gr/QNAHCQTphzHpxURUfPkT5TiDYCk8sNgadW+dgAw3zSsY8yCeOEGq
         J0cA==
X-Forwarded-Encrypted: i=1; AL+hErEgCO6wc3zTuM1OyZqbCXAWIRLPwuRsCD/0yU9PXck+KI14wneNtfSQBVNxL5rCVqz1E/YPqP9spFScGPek@vger.kernel.org
X-Gm-Message-State: AB4q+uHNWgOU78yI53n8fVIFTT55hWUzokdz2lBx/QozTVs/G+oFOaXl
	YV7GKYcwd/HbnBxy6UnWK09hLxE2WmTSK4T8GMH4ArcpBXsh0f/EnPBgI2XHfr6anQ0GdofiizB
	isJ3frrhjztC3Jg6E3fQJvY+UoMfHb/wB5nxRh0g1A7w14ZtEpxZ9uk2r1muQlBU6RfgZ
X-Gm-Gg: AZFdTZffeOsvaHToRti/HLHvwAaUenV0TWbWW93Y+X7kVrTeFhy4ZacHPR21T4H8xL2
	J+TWVE733b5xEEJ7g1M4htZGLy8e/4LhTdDc52Wg/HX4V9oVDDM9CAdV70sNDa4RGnIYYYF4Lhg
	GNFk7acsSBVYH0KkKLKy4w/O/cFH2hHzPFfDOHjFi8T6IWik5fT4wociuCoDQwlDwXxbP1UfMPB
	BovwiFpFkIw7Z672Sw1SGb0c8eX3JMhZNhR4+pxTM3OEn+JtM3BeoQTJA0UzKgV5Tj3ZXXuk5zW
	3nfMGe/FBf6foiQx5zxlziBR0Oa82N1aEoyGfoPg035h61xK75zDfVaeQ63MfuTTYQxY1iTLYsW
	GZPrvAccbo85w+Ej2ajxRLFqMh9rrtcia06Z6yPFesi+8X68oihp+DCBhEbOSN3Hhbby2ls3HGk
	WGXSjcjw==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52156031cf.5.1797417790936;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52155641cf.5.1797417790427;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm66360166b.26.2026.12.16.02.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:43:09 -0800 (PST)
Message-ID: <a75eac9c-32f7-4b03-86a3-e508dd4c0042@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:43:05 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI
 PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        linux-phy@lists.infradead.org, jonathan@marek.ca, lumag@kernel.org,
        freedreno@lists.freedesktop.org, robin.clark@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-4-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216103243.345527-4-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b226b3f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=-U8I2oWEAAAA:20 a=EUspDBNiAAAA:8 a=C08z1z3bs4AeFZs7KPIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: XW_3LkN4Bq37ymyEagKMDoSGLNFfKmP6
X-Proofpoint-GUID: XW_3LkN4Bq37ymyEagKMDoSGLNFfKmP6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfXwZxH3Ihvzn0X
 Ejgf6KagrnULNI4KAK9nfmd3ZCL1yKPXXjO1FWv1fVwvUZGUbDfYx5FOn8UmIwdnVHZQowq4CEj
 2XW1Kd9JpOW+aBwAwCCKbCKfwlFORQ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX633hLL5ydEE5
 8fyTLjDpvNpQV/K+cisr05BZufwM47HyrbjLsoFX7PG0b/5AxoxnF1E1xg+ieOgxTEVI/G9fl22
 775vaez7sdk01+7wsvHLg89Pm0zvZbn6GLmcIof9IAnF+vi9EZKD3BvIKapGoi7y8yu4I2SPPIe
 2ebGEwwZHmUxKdHNpH6UtPUL9QGcyK6NGt4gzkNL9QzaVqb8sQ2qQT88Kug/9dS9djKUHclvrrU
 vCEEx8WZSteWOQ9MlcWuMDXblb14Hi8k2AILeUK9XSOIbTTIilYGorqNBPL257783M2a3otO/Zw
 N9TWeeOyp3QakNTNa3lyJoJoKRhnXuChAWUHY2DCS8gcSSar7o9qEHk37PJbtNj2HxK4W+iZS5X
 WBd8V35oaTIM9n3g9ybr9Vk1hXJ8zrENoW4bknFcT48wr0wjwLAWBWGluX/wMlW1FULF0gQCoRZ
 5Wpf149zVv+U2kDpZNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042

On 12/16/26 11:32 AM, Roman Linev wrote:
> Both SC8180X DSI PHYs are v4.0, as described in the downstream
> SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
> the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
> MateBook E Go LTE this leaves the panel displaying noise even though
> both DSI hosts bind and the CRTC is active.
> 
> Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
> for both PHYs. The SM8150 v4.0 settings restore readable output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
