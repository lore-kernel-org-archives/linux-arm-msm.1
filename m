Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548828;
	b=iBUIV+GklCkNujXOnQnXwFvsSJtYME9iYL1AEKfgUEOonBc6evwz6WIirG5dqM4e1fAH
	 1gbs5AOwKzWdi4gGsZbYscAgCHeiq/Ve0Um83DNZgaJ7UQOkadpXSqnZdq8espf8J/0YK
	 u1PVLtAWkEMHluQFsfiHcusIeDWFZQYpYSqENg2AabXcVXSRgBcAxY6BnelPc6CdyNcU0
	 RD+3KsdgtTxD57e+2Ngpzo7BFz7WqfhRXW2Ky1CtDMQN94HzXSszRDNvufTtjoIbMnrF0
	 Ci5E8nH/3zIyDIh3N/qJRtURA1uydLM6UlecrbRrHdzbkzQH/EMNVJHS4MSC5CO4fuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=sOFOxYlLPNuD2j1doF9sg+WmpSgrtmtAFav76P0qwfg1o5//Kd4iRRzxUcGET7uGqzcP
	 Mqy4aiLmIZnXIA6uC+9ugS/6sUme1Lme30yW31E9k3Nr9gIBCAxLR8VReVaZshRV3C+oF
	 vWF0WSR77iFHMNmjwxvRoMGPgJsI8qe6U21zFWS4n92yKrvtnYg6SORW2A3biovzcBFw6
	 EKz6xPfgOPqDbiCpCkJLAlraMUUzXTNtq3BZoU5D22YBENIrXUxrVGpvwqyVp1GC3RqpR
	 S/ZBvUK0f/1y6Kw+bNcnzLm868w41G1+Aim7yD3pWsLHG8f7cTP/W0Rw4khWDhvRspQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1B5606A687
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1B5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkSg92697564
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3saqqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso5868984a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=bBOvShV1K94BXPyZZn7vVXYz2aY5F87+HPlHU7NiVapOmpEpoY7PbYqs8BIzMBUyMY
         6dMghQGDz+tjE47pyz5Goqy5ZKfESqGzfA1p8fe4lx7MLIiFQ696TMvLSJQa8wArwAXo
         lbjy8zSdsQ2a481lw44llJlZgOMMtVNdj6oOhbPuiyKFh/WUTgjjjuull11CX0nI+BVU
         dHN39vAnzpYPEgWAoNqBPJSaPHI/JZWSQUJo4bQHIH7OW8pxxyxSIbi8o0S+AwGHNIDt
         3oB59MwLk5LXqyy077e3iLY0pU3i6H5tWQb+kmnK43RxDJ+Si6gMYhY+p36S8Bd4ee9M
         CA5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=g1xliIZQKefTzR024ONq05+yKm66es8nKGCqh/j7gVA=;
        b=e/MEXdeE1XIWeR1WV39X8nWSyZIF57EiI0GRDl2PbYyXw+vB2gH7KTkuYqogUCuk46
         wAn0FUgHZsnLYE5R4Ckei/iBkwIVioAE5CbNcoGSDlgVDm3sMimMriXBriXUzGMa8Wp2
         TDaO22+11UEg97T6OVuFUUeuCDotYjH0bc1zvLf9h3oRyhvBLprSXxJCI2d4KhXDEj86
         hAnLOhk+0b0RP3pKoIBuV3ZL1fqYmG8eCWAdPT2CozZDwJh5L8KNOfKrJc9eEoKEkh0x
         VklDAe7A+gkv6XFwR7Nx9hJHGJUNiy3NAzXmCgtb7SGXwmbSGpvKx7ETrsgra+Z9jItT
         cIbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=XXR5EdKGP0Oyqn58IjcXpL8UT8TVaYDFvaCh1R88oiE5fMNXt7aLExXNPDoUYamYcK
         rHCoiB21EzaCqvLt0VdC79JiHfg/TcT5poYyUmaM8L5e3HkHklt/SOqNlTTMXgZ2VgNT
         zy/EXzQ6j5LvynGEsXpPw27nswBOtYPcXbSpDqlPMILoJ75lGccBqHlrUnxUkMk0NAuk
         1CJtxAQX2/V1fYVx4peSt0q0KjQbLLTFJncDXSsg7hJJjK9DItGw2Azbi94awHEffQaw
         Vw/7b2tC3bNJOfZIC8LPIcxLAPAtCU2KIoiI20qCWWE6L6pssEKjbDCzmK4D85oorq/I
         IIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=NbT/XcdyGc7KWc00x9NuyzMwBpCHQfQIDDJ1rlp9cyrw22q+7sM09u+p7kZ03D8iRj
         CGOqYcRqYU9nwLPegwKpMzzzS5aWcEPdwfrjB6PmA9mtGGRq9eRpX0MDQIbUVT/44KYG
         9fhIhj69H4hbzoNLKsP9l7OW/V0MSDPAAYu6325/AoXBr3RwWikdwGkd4xJBGt1B+5Ny
         /XbqIk/M5GEbRExS+m2IapKkRIrH5pLvrY3140O4lXFHxaza0wTRHOxZ46jJk1HGFjmF
         /FB9wfJhOGpoZNFbjJvqV996pMBbZYuga3mEUHABh1grCWrRPY14U+yAISoMOzRXfTSv
         UoLA==
X-Forwarded-Encrypted: i=1; AL+hErGZNZGlKfiNzDxAy12BQ6JUufrYkTq7K36TqZgyH9hqLNmdh1TPUbEnMNgn26xD9Rr5MpMnKaIadNHRVuWR@vger.kernel.org
X-Gm-Message-State: AB4q+uFuPZE4mykQ6zSQhP7u36XJm1e+Y9qwpMdNf5SDqEG4tlqjLkEQ
	MDa3dnqTMvAyYhkil5yzZ+4Tgsl+kYdWLb7zgVN81U6Zp2WdRPEYkYZUJqkze4UcW+GP6sYyP1+
	UTJPpKIEeB8AfwxqH3McC6BAdfwgqcpFCvNAazx9pdmMOYNU7QUhuBvebZXCXY+ftHm0neKoLp+
	q7y4Z6uuwkbBTdvHQ0510iBB5WGWBrOXt6+t899yHVSn0=
X-Gm-Gg: AZFdTZdTMV7kpIuPWZXeYgnMZ9pslaSPnjbhEPuqRS5lnnw6F6ZoxtHrOv4MiNaOvxn
	baWM16f6crceqQ7fq6gP8y8sBxH+KOzjbzKFb6HJ5krx8ZNNhR1OmXpinWg/tnD4YmLyJQN2Ivs
	GNXBrqX+TsjB5hAwf80L4G008mR9wfW3ZdECb/1TE0xw/Q+mWanbZHQBAvq3ZIPJO2XUA+
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867463a91.1.1798548826169;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX83MLTVErCIwZ
 eWZG9lQznB5SkxzgM01rMifKraW2+7Eitc8CVJG5T7oHlJ5Czy61DolSnb5XIYyCzgHFrI0wFaV
 RWU80f9w8HD2cj0Ka1NHZWlNfiSm+ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX6kNBemQfuIIV
 5UEhc5SwxPsrqzY0K4uo+01FWKr9ymYU+0Uhlvh6xCfgMwc74oof5MI1o5cZraFsYLY4TpCwyoK
 KWBAZxF8yQ7TLqfzxtLXcNWi+GfVvuF445JhVz2eSZdjgJZAaMQmPsLSiv2IAl09PPt9aakAzGv
 bl66QRSfGedfCYTG8GtSkNUX8QSo0vF60ikkkRY8ar1/OkTEJ7ZbDXc28mPXpiuIAfybh3OSqpM
 OevCX1UpE6znR/IWlFB8d4MMMWgUdZbM3Yy5U3+eLmPF+dP5X/A92AZCorNQrihVDVkRsZUv7Of
 43zwgpkaPTU8v9V7ldU9fh4fyFrScjLW1ktTQqNt6p5e69ZoevEbl7jI8l/4+lpNFDhL5Bpd5Xb
 qk8WcLQVIeQtsvEGCj5MFcIsWLOuB6+OqBvcLJAl7sJ3AUOJUYVzQZt7x4CXNywQ2oQtNOvMzfK
 N91+YwD0ku1UxhGNW4Q==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33ad5b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: bkZdRTSvLr_ftQ3BgNL615iWg_36oKwB
X-Proofpoint-ORIG-GUID: bkZdRTSvLr_ftQ3BgNL615iWg_36oKwB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
