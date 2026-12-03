Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305954;
	b=OJpj77h4xYS7IZEs1nf4TER+mDFbF+U7U0YPI3HdOsBWTZ9efWS5WlSseUuVetxzFVDT
	 28SoJVt/rVP+KnenhxuTWRGu1LM54t/jVn+0DcTfXXMqATOGMKtjnJN1FjMzDhutQJTIN
	 v6NFuF/ptMQXtAJTmZkt66YfXhrpDomrnesGB7rWzYwa29HM/Wco6Qyzt3Ok8F5lo6uy2
	 ctQpNQfX56EiZoaAG5kTiXYBWqCSc6622vS3JhlV28I0t4/wRrrqA9DzKduzD96pnlFh2
	 opPGkBJ38OOBuEM5mwZkuXiWZdBkZ20sn3pPUAN4fqDrXVFuNPXh7sqwfcH8OJU/mUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
	b=xFaHVZPjSnJI6BswmfX4V60WjCWdVNaJgAEm41NW898iwZD0UlxQ07NwMVg94jJFcJ/a
	 vy37uiwvUD7buRkV2Awi1eeCmvBQiU1ICwgNYyWxJu3/m9wYu7KDyh8YeqAKYAZg5yZhi
	 kH97K7RcoLWUcwJO51xa4WCXRjlfjCAbhKHZxsxcIWkNrdGiDNS32sGKMcxycRL5u14s+
	 IzELg7ByKouEP/H/7NJ4c/JIWGu15UFCOMpmjji04JfbmtLvu1PRr2Nv9D7i5fmXf1NlI
	 jo+IT8tKi7sZmiNAAeT0KrAwKF3vhvnnO/A/VoOqRmqdxGDrGA7KY2luM9B7k9UfM7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAF2606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FAF2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmQ9f1565821
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=; b=TiJKuc2GMqi2wx+k
	FGtO+jXs4gZoJ6iOiFZtWg4q8ktCRgiIulrUEU2Ca22opKaVvIdce3D4HQi9eVBk
	FMl2H4Qn6qfxpXY0i7+BiLNl4Nh88UTP8N7pK/AWTjuxtODupMXJWgzofdUzHYed
	aaetOSi8+KWq7GlQO5joTDbDjOKvrglanNlrBE/IUXSvqyUyWuhFLVp04mE8/Od4
	vEoVvFjAdwwQQQiNY96Mvl5o6dtb6JmIhmFOO0ikolTPEKXTk3gsiZQKJTOE/bEL
	7a4aleGjXlf274jM3xecUFuRBO+OoZhBXfUdSquVvgL1tQ7s1dloCZaLO9AQusBv
	LFQ+FA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdttcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:52:32 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so895538e0c.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305951; x=1796910751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=DwLD+9NXuWPIwgdxWvRufLQc6bDRkfAoXPanZ+rSrXczXFwJ2YJEJfgBg7K/znKWMp
         tUwBFoOgMC//nCP4kQhIYfqDHUHhHLSbf06u1/bHYHHrbUHBifPcHEEb332gcM3ASbjl
         fkSP4EwiwkoZzUIcmHflu04QHW65FB4HAVAMvEKSwE/6xb61Kf7UfhHXJFe8Xqv4Xf0a
         zCsI0N/acfs6Tq4rHZU+P+lHiqMjV5pxH9usj6KTZ/JyL5rmcBTJadOH9NM5109wZHvP
         t90ISqvPsPwPRdw3JjTTNqS6thfNqLTUyD1tvbHaLHlg7Lrs0sIEqxBv5plQ23SziTqL
         N1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305951; x=1796910751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=qRcszwAYfQUYPbeyrDCzzSLX6tiu3ZhsvcP3YNTMAWm/xN0kvt7W3r/zvgAmv9qYq4
         NqSm3PhaUukl/6vNfLnThtO82o4RvkEXwh2+wYo6jLziJOV7edmGNOfKFHH9zPCg+hxT
         GI8CJDA9mCeTEPSLFLwo/TkQUrtbWktgJodIitSoGLXGXxHb2292OirhHFRaHKNI6jb7
         tjD4VpvDvkK3TRWJg2GZBhoXHojssTotjW1CwdiBuOVEMzrN6XDlekbgwZpnl1kr1DpM
         E01w2If4noaom+zzpE3qRcekv92K1hhRzvWPjRn0TjdqLodoMiFlPG9RDik0GQ/YeHuf
         +6og==
X-Forwarded-Encrypted: i=1; AL+hErEcaGRBk9iF2ARS1m/l10erRZTueEVISrk8DtEqhvvocHfaGZ9LvhKpSTQ295kAPI2S5dqYp/LcnxeS7xqM@vger.kernel.org
X-Gm-Message-State: APuU4Z+FR0kbEOkybnxuNOnde9FRa7RWi0caGC6+23AW/POngL6zxtr7
	ojTbDPQ7a8v1f1oUAxvDTzSilk6SSBY1H+m+MKTQ8H6R/W4cu51S+Eo1EVJx2Qby6gnjC+HjbGs
	weFaph4jBucHoOC3mhEJBgri8GSu137pSxFh8x7T1n4+PMgzsMo0guedHkWOc+JxWkP4b
X-Gm-Gg: AZFdTZensM0tRUvOYoVJCbSKOatzwnt0Wd0Hl3lzN4VaaG0hgrCuNQa+oovLd45XV68
	iNztriAUL27Ylp/OPfKyKTJDjT0z6KdvzRJ6jy2ZAcGFvyI3LHM5cW3SwdkxMze8+1J/Q4KQwHS
	dUxTwcAg/A0SvcBnV41Bb6A9CEuooZ0SQyXSKUmIyYGCcRipWjCyRfiwbX1agSbUioU01QO62ze
	gIHwKeRQ/vlI4EURLmPk/e7sqBba88cNOTY1Pnp4DaKN8ZIoMBklPRbQem0t2JDKneX4blAwg8V
	n+U7YFhzF+pb6NNgcKmQdr7peB5IDvg79z/wrzB0nklvNn4NMVIg+KLskATKgFd6mJtL+EIlO0O
	Azxhw6nfcpK6IjAN97DqPEQs86k9itYNAv/se6wfHmrCBO0a8em/K46IRaZapVEgPM7eysw==
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950901e0c.3.1796305951310;
        Thu, 03 Dec 2026 05:52:31 -0800 (PST)
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950879e0c.3.1796305950804;
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1468510566b.8.2026.12.03.05.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Message-ID: <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:52:28 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: sm6115: Add Motorola Moto G9 Power
 (cebu)
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-7-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-7-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: AfWQlhACfGZNchLSVrKG1ZqKtg6hjvOM
X-Proofpoint-GUID: AfWQlhACfGZNchLSVrKG1ZqKtg6hjvOM
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b117420 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=IYARjNXci0ppEEgDRxoA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+YW7WQXPiF+R
 cDPHr1JASNukdIF+QnQUU/hYRn/gMRRYWW8FCaNxRAvQ9vQiOjhZ71O0Z/MOlVUUd5pb9aDasim
 vJnPF4zBMmsDvdbZAOS3oKY8KvMVB8M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX01DOpwEXHi+g
 p5S0LqMwt6dyKp4d1JlDx25CDrpKqx39dbFdgoXjxBWhpTuWEndUBoN4TmAu29EPTqvAre7bN/O
 029NkjeJ4SkIGMZYdLsYZsiXiiu1sXQtRDR1mAgvO4NFmORSKrmXFyTdLFYxsxtPiiU8y0/ndfx
 ftwHjfPEw0xT1FpNj8ImhgjDWh9thM2k832ee16UB/WnJZUxKxxpKTGqYL1ei0UZoswoK0kmYZo
 sM2DrWSFGwIAHNGBejAwuqRrtSOsLOP6yNmAJAGOtbWaftoL/5oCkj6Ix3mkAnzGcMulZ1rWUyM
 v7HOPLdWTlkDX6Pjw7K8nUgtdg/5EuzWapOovMiNTa2QH8VPBBw5bXubYCv90D1t0mNMjp2MCdj
 gzL3c4eI3gMqvVZPna5rF9PAUy/o1X4G4i/LEOh/pZ83VMrzkZnWNuZbw6GAjoCarm+qgSlKoeO
 SYh3uZFUQwkzRwiNcTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add a device tree for the Moto G9 Power with the Tianma display panel
> based on the Novatek NT36525B DDIC. The panel driver will be added
> and enabled here in separate commits.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
[...]

> +&i2c1 {
> +	/* awinic,aw99703 backlight @ 36 */

I have no idea if that helps whatshowever but I see there's a
aw9970*6*.c

Konrad
