Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997468;
	b=vYhF44c4gOSzZ9wP7CYQOWS0T05wtHbjjjwb26au2Wtnvs0HEo0h33WkRbIGCwQ4/lmr
	 Tu7fM2TrFCLs4X/KTFYOxM5FcMnV94Y9GR9F45GhAwIrc/c8vNdQp/2MzHjbWO3FNX+If
	 StBmzyZB1HwkyebCL/a6Tp2YyOqXNFB/ZxHuzZKlFoJwCyELh15lfNB6eNuWseyQXelWM
	 KZV6dVXqodhuv2xtzf3/iERq4VD0/OsOtAyJgbqDsVhSJkCySQOwwibvEFY7M4KUoyJtH
	 8cFhEz+8X8MS8pr4FQ7ZpGg9npmvOBxrBtMVSvhukWUHw5LvCQeK8SJFOJt8pIycHDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=;
	b=vUBgnY93jS1A+oYS/CgrAdHdDSP5VYkrXgPcVD5pJa92qmYJ8+WTmKLU7MmHNY/1wC3Y
	 jDvDVwX4lATOE+PW8AsbUBlEPlWcSXO05jkEwJKNtuV3YXEJJ7/j2cQRvgDNOs5HN9Xmo
	 ywstHNlJp3rhW8v7VCWMjwwuckW1t3ZtkxGXSmsQwPn+CS+wxEGQv7t1bze2TNSdamGSq
	 uxjUtDSSwElbrUR5Yi+b1KaEjsynO2XO5U2HbpvnPuk+2lf0y6s58XdbOfGSRODgcwgqG
	 WVYEM8fbklLbWCJssjGTRgPauSM+eZVOjgjX0eSp7LnGUBRVI1jmgcR5LDJmdi9ueKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWMz7j+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvEw6+p4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2BB606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWMz7j+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvEw6+p4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFnA3882434
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=; b=AWMz7j+VfGSwql8F
	e7MNX5KcJQ3E336KKw9Oo+fZ+J0RrOoit/cHon4ipbztxhnxW+EA9s9CPlMc9WN0
	qa841bUSEh1etjCQ3u4OnzBeLeAtRH/E23CX4RmXFT+E4nPvezA7snDYBfSE4Vqa
	kP2ej9r4NdvnPk5pBcG/LpOwIkGgzcWoJlpewzTdhot7VgE1SzoOrCrS4yK9yppW
	ue3Q8xw1JFjNwnYpJWVtVq0qUxYtwgee3QW5KRDOpwfVxDLHTyOgQi0TJglLtGG1
	6AMqW+l4gnsvpeMZMDVAe1Qghm+mkSq2uD4zsvqcBN+bIwoFSEdm4J12OudbDAGZ
	JHauiQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1j51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:47 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c4997063aso1738821cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997466; x=1797602266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=;
        b=dvEw6+p4+0YPXmGexmpdAGE6KAGSL7i7BTZGAYEG2dG6KxQbkhRJjA2q8kWKuKkkCF
         tJ4FERKEyspNyWiuX2dX4/xkCpGmPcTuErTyPbhq6Stynyuyj+XzbnPF6zbMoT4WZIQp
         Vzqut879PF8XFxXRswwumjViAK4yDksdvpOui58kgf7Z6Rl/pjpudHvbIbAJoMaOAgL9
         7HQqOyvCBaS6KHjecft0z80EvmnXSmLbKNDzYQMjXdXv+7xCHLDAjoCQhyO5dYqAQhlI
         qeaXT4EHTspzcvvfgeq0DUNcCXfvX3cBeP1tWH8MuuSGE9brQsN1nwAfgFJALm3vcrPs
         lrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997466; x=1797602266;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=;
        b=vU/bCOGqZK5gFOysepZcd4BCqzVz0qKvzDW/oW+YeSr7qc/lC/VcC6M6b67Kq4+NbF
         dH6l8+jmrTSGT4XuUEOWSrA+6mhpfszKpqejw4/NMeOBVUfi9kC/XsJRQrlYhv/cSJXY
         1SZIyLdvBi9ECVVAH0AwZ2Oc6OtlhjpZ/N0WL9U5vMeaYV8lPDKo1EKbIY+Rn1ppY3Lp
         xWFIJ6qlp0DZ7fMKEOOG+B7mmTv9fxmvP2b8+y2NI9HB1GOJcZhTnioD5z4ZjP2+hbQc
         aHeLM84bbNsuPi+A85R4qZ0ZubnWl4pkgPHhZOTjEMqFYEEFHkXCHcl9SRWmNMUHAh5j
         Ky+Q==
X-Forwarded-Encrypted: i=1; AL+hErFjLHKjWfXONRiIxX3emo6DAZUAV9qnBR7saBFEMOHzG/BJnDTtMmnXqSA0ZABl96fRwowSgg4xmv2AFgj0@vger.kernel.org
X-Gm-Message-State: APuU4Z8UaUmNo3rYz0xlxhI1xH8da9FLyDQmBJ859KO5a/Du9QRWvrnX
	TULwoq9wI1+DUAI5sFi5Je9C1vfXnabKpAJxG2uQ/s3XaEbLbEj7bA18Zmt/EWja6ef+CD7F4eb
	rdoiwtL9D6h+n0fXjPvbSdVROWgX170t920NwSOMpbB6bn8tKPZ/ZmV4I8/YGrix0K7W8
X-Gm-Gg: AZFdTZcTHsY0uan9Nb547GeyziygyhbuE1VuPQS0doqJMjVV+YbcIvPGy2wJy8jFEwa
	/WfH9YCAHxAdtOyhWA4PQ57gYEUTf+2/hTQGZfm+b8EFEgPf7N3Pa+4RFU0YAse4hns54p3o7HV
	3N0GzuAQx2E103yaF/sZFWLyuumUTVCXimwABlDMewbcotVlRfPGCNlDxYBZNbHm5I5ghU2goc4
	1k227n1hawvL3vsj/lpQmaJ2FKcrmS1uN3V/owM584JWfXjWaiJWlBm7EC8Pjp3U6nmD2BzHh8h
	9VASYYUBgekOIeIl7ZiPlk9nKG0sK833zomQHaaTiVqzjBSlmJMs1aMmCgZOOcf+OWC6ho+CbrL
	YrU4riZHM2Z5fcXlnMvV1g6ZT6hwg9u3yR3E8hJV2CtSCBK6OhZny1ixIjZV5WC+ilI/p6wA=
X-Received: by 2002:ac8:7447:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e990c4881mr47430271cf.2.1796997465977;
        Fri, 11 Dec 2026 05:57:45 -0800 (PST)
X-Received: by 2002:ac8:7447:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e990c4881mr47429781cf.2.1796997465329;
        Fri, 11 Dec 2026 05:57:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656703sm83908266b.5.2026.12.11.05.57.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:57:44 -0800 (PST)
Message-ID: <b38d0605-ac6c-4d9e-8939-ce4bbcb42da8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:57:42 +0100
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
Subject: Re: [PATCH 2/2] clk: qcom: gcc-qdu1000: Add sentinel to GPLL0 even
 post divider table
To: Vladimir Zapolskiy <vz@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das
 <taniya.das@oss.qualcomm.com>,
        Melody Olvera
 <melody.olvera@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261125213433.1438537-1-vladimir.zapolskiy@linaro.org>
 <20261125213433.1438537-3-vladimir.zapolskiy@linaro.org>
 <67b17c55-e87c-464d-8c1d-fb015041be2f@oss.qualcomm.com>
 <ec5e728c-e266-4df2-bdeb-6564444a7222@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ec5e728c-e266-4df2-bdeb-6564444a7222@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: sWIbZbgjYhSgkUx87pWrwzJX_zG8B8Iv
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c015b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=dwaqYXz9oP8b3tjgNXEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxF9TgI4zaFTO
 dLSvS8yyjO0oI5H+KOcFQHApKwFnZ8XqCfGXpkvyoJYGVpxgz9EHl+UxsgpcgNpjTPAjSDJJw9d
 5sBHATdypLZo2wKV7mXb6s4Wy92hhE/13ev/myNwzWc8Cgsf71umSPWMGJBBuxAcjcnnAcOo9nC
 5vQsJeuqyAVjbEqlRhUD9nLIInzOateSqRTVWQH8NJR51vXf8lot3Y7mICHCgDwF90nTFwK5Pyg
 F1h3J3TQYsCMSgGMMYMERufCJZBG7m+VAogHh+B7XSk68nBvlea6iDosVl6UPs7owPMqI9divEm
 G+1eGOwFd2NjaQkY2Ds0cJM+7teUTkusTapTVeqkRajiQkCrbR8Hm47KIgxsGfDcuPsN/tnyEYK
 K3uL2EvHMP455Ftw3M/aYzSw2Xd9TKl6JBLqAyfVfT022ERNwd6dP7CDB2YrcCgZTmNgZHOXXmZ
 oTQkaOUYDIm1zudj3lQ==
X-Proofpoint-ORIG-GUID: sWIbZbgjYhSgkUx87pWrwzJX_zG8B8Iv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+EDqx6VL0pCi
 o0ymNS7bd2mEB1EinT4w3e7+aOwZmPv4N2G3fgHvyeazE+7lMVS499c5FQZFyJ2LyltDN3s8bvc
 ugJpzJaOUxdTNqBk67duDLlLkjJCzvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055

On 11/27/26 1:03 PM, Vladimir Zapolskiy wrote:
> On 11/27/26 13:04, Konrad Dybcio wrote:
>> On 11/25/26 10:34 PM, Vladimir Zapolskiy wrote:
>>> The GPLL0 even output post divider table is not terminated by an empty
>>> entry, the table is passed to divider_determine_rate(), and the generic
>>> clock divider helpers iterate over a table until they find an entry with
>>> a zero divider, thus they may read past the end of the array.
>>
>> But there's a .num_post_div?
> 
> That is used by driver/clk/qcom/clk-alpha-pll.c internally. In fact, and
> in my opinion, it might be better to remove it and to rely on a sentinel
> only, if you also find it wanted and acceptable.
> 
> And if you look at clk_trion_pll_postdiv_determine_rate() or
> clk_alpha_pll_postdiv_fabia_determine_rate(), then, as it is stated, it
> becomes clear that the table without the sentinel is passed down to clock
> framework functions, and that's the critical problem fixed by this changeset.

Right.. sized arrays are of course better, but reshuffling
half the kernel (57+11 files use clk_divider(_ro)_ops) just for
that is questionable

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
