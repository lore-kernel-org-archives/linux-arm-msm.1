Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421847;
	b=DmJasZIWGt5P4FrFGd+GhDxYg+UXL8IHhRdpbYw0dFuKiaBYtsjcvcIO5T6Gx+kdCa5l
	 3uZvAmo/MtW0fRUxSLTbO5c7OpL31feUYrEc6BVExRr0xqeD5Tzu4TtcN6E4bTYsnJo11
	 bZca6DMjrqvhGkbISzGmc0SiTW09D+kf/SduxPOSVKuGmf+MmCoTHU9YieBUfap9rxvOI
	 8foeKdNJm0CIYsVOnhe1N+A00maO9T9NWmD9hJSiSIs3uNzYLxLiQzRUUe2NhSwzWG7I0
	 eK2DApEfDzElpw2rKuZv3QTg0iesjFMP3K2GsoAEW2UyQ+b3dCL1cJ7uZrIAlgbINLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
	b=zHTEkvBS4BIcpPr1oYt286jBjQ4JdqEAX++ntGw58MnOwR3hjKxaYErUvlKiqqg2dmDz
	 AI4g/e6xtW4YvPdWakD81XCH+KA0nIiKfd9x+eOPS4pCIfQqPGcubE5axWtcT018HbM5+
	 2ylG3bAV5mt6oIjyUo7VT/q2vhjlo4NWkaDPN6H+UKJLiTPctzq9OqD5NMEdM6h2sq/Od
	 NqOtka6fQj5Vs+wwJJ0Fy18xKidPWssw1lqY2fbAB8rmtu0QE2rjnd2SSyEs2f25W0qCr
	 WdhZBOBlJW+p8sCt85gq5p0Ra6DwMv1GupUiBme/TODhFzBZv1jtVAHhMW/gS2pKz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EbSO/Ycp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaQVqCpP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25939606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25939606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbSO/Ycp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaQVqCpP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbhmU900188
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=; b=EbSO/YcpsdxIEIWv
	kFPz5GKZjVTvucGGv+MG8cg94a4WSc+Y/Ek72+21IW4zwgMt2wxTyExAbETdHZ2S
	msOnoMfs7VuIdUF22XfMhxi0sPCppfWsUxIG1UXiKvg5FHY+PHthAOPvHqWeIpDD
	MnIkVgQ86crVPQND/lbo7Kr3FOgdIt7zWWp0OuKXX0ss0qIfhQHciBKWgX7xbcPq
	JXK02FVN88DNK8BW3Nulw8xHHPg7IF+6AfX7uM4fmd2Fh3WR5suXVTxpL4LZtWma
	lbGV1M/DouogGNkU3FctQ1K0Bj4kS731/TXhPoZe9UGLSKYa35HeDh33ml7jDGaG
	r+AL8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1snc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:50:45 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso4086711cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421845; x=1798026645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
        b=IaQVqCpPgvc7kP/n1LXw1ePHLsVA/iqhmC4hs++klhSrCHQuZJ4KtIxkNhL3Nt471L
         TG3ZKWcqlmTqwHnSKiHI6aWbxOpUzFBJn3WqNkI3EhYdQmvjzj7eOkE8e0OusLr/4C/1
         29ej6mywCXAC2L0GYPFAHGSbrYI4XBTBTAltXQ1XZYWrKE7vh0TVtIBJls/eNXV9gggx
         AUAvgjHfxZvc8fg3FBm33CqGn/2no86hdx7k4feaB0bXkim5VyLgCakYmTwdNk9Q98Qe
         h3ScT578py/pEnT+tzVLcvLO08U7Z3SUHVA+mhYzNcxCeJvpt8HhLBXNoAk0zJZ19ufj
         wPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421845; x=1798026645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kGBOGJh8Lu+79cshD07WqahBquiv7ZZ5u667sIfkGc=;
        b=tjmLS1vXkIhgWEOfEtE8X/oGzOlbV4tPHEyXsfHFU9eNi9YmW54c7vlReIMMPF8eSd
         4SH9CEM+lwyUy4xitV48/N8fzyzS6BVU5K+/8pGLD9/lssbBeQgNv94WGcKCvnzF8/B9
         i0f3m0XF92cdieUqf7fZzCxP0vUieirHl7SCT5KOMpLf7AVVjKIw5KzYVUow7Tz0TIdh
         shIn+cwdfTvMljwwV2JsY68UjYbkX9y+pcL9c8CsfuH8Xn4RqcwSY+kRPRZ/Osw7tljR
         KYh6ZalDyQxDUo/PCuIm+PM8n5i+zX02L6JpAKSzJGCrYIlOIcUI5YhGJFaWUuj6KKHD
         8wDg==
X-Gm-Message-State: AB4q+uG24QF1wKQr01hJc+tORrqF1fPQ+3r/h7qd07pcKKPHDa5//LO2
	pAMsAHvBEJo7qFdx93ncJzbWE/I0a0eD+QecRI3SXRzj399BUIRVuFCrzwrxklm1wtbWAtHzad5
	cBvO+06b+1taeahGhu7POd4tkIeZ44ef75UYpbyfGFzkr0gB2ncMl0dDAtDEacoKoZPZb
X-Gm-Gg: AZFdTZcumUyTJLCANKH5FjHhPfnqKssIsmcQQ/Xj0UGGyrDZckRMD5o3FIBGGBSDw7K
	M7dkmd1KMl8tb25QJzp+WiRzolWHpHUfw7Zqa2MHgvZXTqlVKfCUVqNHTm2j90MC1NOkHuyply+
	GCuJ06m706qpkDNaAwH88bC5pPt4x9PnsknXDI1TIvc7uN4FhoG/iuKcaduzs4qYHb7bhOCt2u1
	wv9Kvpv3DJJ0tAteOxeksLK6fP+nQDMTCP27MhE8thIEikZo2Hk+PcAQG0Pk1mnEaMYlRqjl+3H
	RHiRRCsFsbLCp9GZ15LUR3lXt0o+65ki3Rx1pL2cbUoYrwT4W4Wc+Q6STxXM+yPTd70Sa5arc6s
	fOgXD+BJ9EgfoXoPd6tOfBh0H7nPSiGhDurcZ7z32iwuUyuRSRVFgNxwV6g7txP2HZ6KhjwBOWq
	BN06JflA==
X-Received: by 2002:a05:622a:e342:20b0:55e:d23e:834f with SMTP id d75a77b69052e-5603dd00175mr40964931cf.4.1797421845400;
        Wed, 16 Dec 2026 03:50:45 -0800 (PST)
X-Received: by 2002:a05:622a:e342:20b0:55e:d23e:834f with SMTP id d75a77b69052e-5603dd00175mr40964651cf.4.1797421844850;
        Wed, 16 Dec 2026 03:50:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf159sm69439366b.59.2026.12.16.03.50.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:44 -0800 (PST)
Message-ID: <973f5dd0-e301-4a30-88bd-d5d899d8d90d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:42 +0100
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
Subject: Re: [PATCH v2 6/7] arm64: dts: qcom: ideacentre-mini: Set the VA
 macro DMIC sample rate
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9ZEl+cCdK9K6
 aBCBgppvmHc9nKW+lSDQdYtVhbAs9BLrtC+3rcIA0AHUWNMoH3pj9gmaMwpSgUH8BRmv/ZEKsxR
 5ZOXFjOJatpGoP6PnfTcnyOkqYYqPdYcF64ELp1Y4CHbTBIMi5OlAWTq3ey8zjxlihGSzsEMqUh
 s9CUUJXItZGBgBrtBbxP8on9gryxQKC2+hW77kASVBdlM1Ae7mWRuv+GkmptoEipp3q+kdZYsX7
 5EGnRmgJSrHwJooWFrJmBwT57lTMvbi2BMQdvuu09/JQ4VEZtSv8vYVtcy6xzOxxmW9BK/+jYLN
 Kwp322kqdcJdcb2jkqj3h6I5XT4Lf0irhMa2GuHGBJGG3E8B9psy+lg42sckEvBafuiPutplexv
 12nBTgLQRdWuHc5evrVMALcAmD0cr+6x5jNox5T1pIaWdnogCNh7AX8gP/KMRAy/Q+uWB2pS8zH
 nsDWacgNwsrtAYmY+3g==
X-Proofpoint-ORIG-GUID: DJRuW1hfRuxbwq9AK7B6faCAAbwYsHM9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXzphTvDe+yuDN
 /1O5F25rNQwyd5qqrtg373dfnvXWa60iTESdGMoyhhuli01IAZzJ1DqFBLoeb7+0w/Q6Re8mDox
 t+3PvVtIR3YIJRhYk0WDzpbudTzUe8Y=
X-Proofpoint-GUID: DJRuW1hfRuxbwq9AK7B6faCAAbwYsHM9
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b227b16 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=sdqFdvtblmxrANMWvGgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Set qcom,dmic-sample-rate on the LPASS VA macro. This chassis has no
> onboard DMICs, but the macro still provides the fsgen clock to tx_macro
> and rx_macro.
> 
> Tested on an IdeaCentre Mini 01Q8X10, Purwa (X1-26-100).
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
