Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263258;
	b=gcQ4zUxyvGIqp3FFqgCwtGIbL1gM1B/BR78EGzhdQ3D8sS8JEf2AabIl03tBZ/lT29Fs
	 J1PQ43/0rfZG9lnj8uR2yt99eNkofWG8qD4kGP03gUtwZmdZ7Gq7SP7ex9Z5trcsvHAFP
	 scIpY5Y77HG0pUHldQo/OUTb/ueUw4m3CseqbyOMuVWsIHdSaEogIxRWUguoXguCaX1Ln
	 ncuxWgSdzMzjJo7dji9HtPwW3NNio9nwQXeOY4+5tTawYvTvv0bIgO/GOVuEbZ6Fu0ayd
	 qb3MVjsKpmlpELdRM7qmheu0fiLIlEBeLoKnsx67hds+K+CNEBJmMYHexoiSSp2uTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
	b=mdqNWs9sJFFQgvdwtU8wxY4C+7PmOu1SiQzxKHS3Fhtpp/4L0JU+XNPELPAMhAIB+T2F
	 iapvKZvB8DF3YXsvn4gc6qCLYHaW4eVG0guB52MAjfjFWzY4FOos4bfbxrmieaJau8Xt/
	 em8mvVLx0M0P8sL0RaViYwm99NtfNbilNqGx/9ucLQpCd8tXtF2VXqCouFPV6u0pIKcHT
	 5W4tp/BvW7yiG3UTRVsbF9pzk/UPC8FZ/d65a2viek9IjNkv0KGnFkyERLtxRyZaBIUUc
	 eTcV6QruzwTfNGmYgWp7M7WTpLgWy7WXFO7pzaQOWAEvJS2vlGswzvFa9/EeI+S2Tgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFIbLFJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPKeb3uh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8356A606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8356A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFIbLFJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPKeb3uh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkH4s063449
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:47:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=; b=AFIbLFJNvOSbRhAO
	JEw/Yb2XED3YNBI+AQNNY7ZPKizkO7FO2jtrs+nKqn6gO/hd96JDBTl1BXE5WEWy
	bkfEvSVV8xrBSyVRP7V9DG8WN2VPAqXoXaBUELu7GpW3V/RC6C2GAo3fZJy4kGl8
	Kvd395Y3G1hNmx4RxWOeB0J4zh8lwMDWUJ50u9VNgnvrU1m/T0MiIXv8zuBoJFLi
	RyLrNgeA4Z+OhCDIY1/UnGNT3Oss8UKNV73k3ElowUTbug3sVA8wDBuMRxUkfIeL
	q0bAoTIYvHSclSGDZYqvGSwIT+dqIXr/6E21u67FAXyW5A8mQG3qVnGlIaBGAPVP
	sPUP2w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch8m4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:47:37 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so159962e0c.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263257; x=1797868057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
        b=ZPKeb3uhVW3lLA6XofEpJ0wah5VS8IxLvAoDo+HdRkUHJsyz4f8MSdTm6AMXN4c8ZM
         Zd5XaIgRzOybexM1eP0sKmKQuuHKyqC0nMkBF5DLgPP466bR3MZH8RNmqYXH8nqquCa4
         NcKu8k5PF4IxmmlyGyZq1fo/QhW9s1/Qq849GetbapSg02y3YaP6aIv//qK1PgGDgEtH
         VuvjbMgxNS431mqYPNa9Qg8WQWhnub3TshhY5oJMPv8WpW9hahTuNj4Q45AT9UC2QwV7
         FG2K++iIlzVbh8UuxOQPDveZdawxZsj0SM/1m6ku1+KLpGiwqLH4AZGNJWjo5j5/TQ3I
         h7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263257; x=1797868057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
        b=PWrmjKIBpx9nf/q00x7zq2B6i84AJ9QHaB+pnFQ5zA55geezZEnEjC4ItSw++3VfmJ
         KmaTLAH2x6/KeghwsQRQfFCCZveUYIeU303yZqJLwSVNKlpEjziOyMXooE1novRDJkwG
         7h2AnOT8pR4y/Quk6orz4YQ62AICe2x1OrX2G5uqw2WxCywyXTEIOeqv0MH7BoXEDCmW
         CQ8C5LylxI5wkGU3eTo5MwV30Nxn5Wwr85ZRzSUUx7Sg+Ifp+PAEcCGXxM/vgTsyp38/
         hiJYInE5AhIXQfUEDKVxOhVPkEmJSh+wfllvD75YvEDfm18kx2RRay0iE+jmh0S60TiG
         E+gg==
X-Forwarded-Encrypted: i=1; AL+hErEiWV3sL0YuJwKKoTaLIrkq5nUu8gEpcPMlZNuB46R9kf90h1Zvp6W6zQV2OrAPCUI+OgUk+2qp38Si8N3h@vger.kernel.org
X-Gm-Message-State: AB4q+uE5pPx95UXLuekEbcjdwvLOTimDWxSYwoPYE6jOOrZC6+LsvBep
	rSnP4tq0nmpnroc7fh1HrU+XYIz22SUDLvEO5uaCdcpmgkst72x3mK2tOHpuzgXoMCSEw+34zFu
	RBSLPJG7M6FVCcgIO1vtV4nH/+RE/TQAZe7CJfG0zwmDPUCtghJhieT/Rg0En4R0l7sM9
X-Gm-Gg: AZFdTZfce1r+7kP4nERuLsRT/hvV/1amhO3I2O/PkNqUFx7y/vXUxEg8JSh2ZZeREI9
	OLFHL11CLSEEsjpe0FQCqipMlfY9CQaNQcXUwTuzBLYPSrN8TSxSvI2usWiYV/aP8V4Eeku2Kuv
	K6j/3HQgbwFsZxYWuCB7nHTNTD6Dt+UqThfd7JgrtKy9hIm96N0HQycPpQ43YvqUqp21HbG52Uk
	JNSkVbsA8PcGTkgYphao7MI1B2NC3v9/EPyR/cV9tA8tb7qLhhWUvbGZJ60VuG4S+eDRVlHVBf1
	Itl/MbDLDqt2kFjqXuu8I1woTvQA1apIQO0vEsy8jqY0eCjMJ67sUcnQRhFC/X8qgP+nPl1AD/D
	38fnlAa12ng6qlUhlT7/Gkc1a8v0jAKPfIDn99sUJAite3yQ3nz7tTSd/uzX8VJFFO+/hGsg=
X-Received: by 2002:a05:6122:801b:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f06bfc3aa7mr4875801e0c.2.1797263256731;
        Mon, 14 Dec 2026 07:47:36 -0800 (PST)
X-Received: by 2002:a05:6122:801b:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f06bfc3aa7mr4875747e0c.2.1797263256165;
        Mon, 14 Dec 2026 07:47:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168162esm187126766b.4.2026.12.14.07.47.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:47:35 -0800 (PST)
Message-ID: <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:47:33 +0100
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
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Suyuan Wang <shyckless@gmail.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127163447.238-1-shyckless@gmail.com>
 <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: obRrrfKVzZ3hDroztcI_nPfEg5Vaj2Mm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX1bD6a/U/kMrE
 CTJMsnYiThaARXPioL7aezeoYCas7ttZcjhUhwqk941RvsI/jzqPWe/CFjIOnY8NkQezRo+EflZ
 nRPvo7XnOfJtbjn8aWPKQ2Lc2WnRqIiVGug8QjF6RNCA2HaboZImvZJ4MoiUJhx9oGG5/VKa/wc
 LL1ey5yEBpN1BHYwHY1lilT9GCStCsigPZxjgR0+ALivn8DPxkxCW+kW7RYjiUy7kaelSL2JZ0G
 eDnQH8x0gwqdLmJKvs3VCXTJx3G6Ay7q15NU1+WKJ/h0ScVIlK3CfK5C6JPFQ42PlrXDwU0hrGp
 rho+BVTV8r/peUNA0I6J9dzhlEJV3qxalcBImEuEsoI9W5nuR8WxxIIZbXgiXLjpJEVSAGlHKYn
 oy+tVrRw7aeDSpBQoxKFECWtDKbvsR6sDacaJMb0HqxxAwjblbCpNmHRQRWv1K9AWoCbPUsNa5T
 GgQkdNV9yjzUoHOq48w==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200f99 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=kR-WNK_Q60tKsscz2CwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: obRrrfKVzZ3hDroztcI_nPfEg5Vaj2Mm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2QoxTmta79W5
 1/mm4y97dwmEr658NohQUjyV58nA0JZuEcg6LzBiEOh+iCZWLBANsrWGuKUEuCT6sKP475Rsl/y
 GUDCNU9yUo41mKeZcqq5NQ6Yw7Y7ASI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

On 12/14/26 4:16 PM, Ulf Hansson wrote:
> On Fri, Nov 27, 2026 at 5:35 PM Suyuan Wang <shyckless@gmail.com> wrote:
>>
>> From: Suyuan Wang <stevewong@hust.edu.cn>
>>
>> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
>> the SDR DLL config or resuming the ICE fails after the clocks have been
>> enabled, the callback returns the error without undoing the clock
>> enable. On the ICE error path the OPP performance vote also stays in
>> place.

[...]


>> +err_disable_clks:
>> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
>> +                                  msm_host->bulk_clks);
>> +       /* Only drop the performance vote once the clocks are off. */
>> +       dev_pm_opp_set_opp(dev, NULL);
> 
> Please use dev_pm_opp_set_rate() to be consistent with
> sdhci_msm_runtime_suspend().

No, please don't, that API is horrible and should be avoided, as
set_rate(dev, 0) drops the OPP vote, keeping the clock ticking
unpowered. Here it wouldn't hurt per se, but I want to get rid
of it some day..

Konrad
