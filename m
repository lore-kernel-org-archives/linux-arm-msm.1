Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558656;
	b=l+oYBKLSJNvu3iDpOh9+sW3f03Glf0iLFG5LEcFe2NSoy6ubAFdFhNQCDKH7x88xbBWg
	 DY5Pt29k6Bjf32YItg33qA8h6EpGhhVPRT9kGrYtw3ovCStgTZQZdXa0kUdrF0rJ2NpO6
	 RvKsHZhaPM2A5jFGJFa+2uhb++WAwTgFXRkAHIKI1+mDAXeVM10TdH7mInewjxRssHnDg
	 LdMpaKXNzQrPp1ej2pUqa3TYKdBPcFm9LI7HRgZcIbet8amO4Tp3Evrmwooz/1lKlsZZC
	 u/fpWBB/UbU014+EOo2Lm9HxL93iUe1KQ4xV03sUoTgLLj5xpOZwelGFlce+PNChAJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
	b=SIXITsSbapagpytFVZGwvY3LgxqeECmuqa/cmC3RIMCAjFOkCpel/rSsKkWDXbT906OM
	 9fMHH6vHgsok9L4mlqwPtoUR1R3QMzBwfYpL2ae0yo1F8FyUFZDyL7rYojfBhkXslirow
	 ulnFiLnMzvVT6bbXj6kXquO/l9FxjYuO2ZttODDZyMMiNxVSWphAezhq4GCmPr4h1SaOE
	 vXveT5NAITm+fecBaHQMUIqOYOaF04FB9u/KtR9/bddxUAytgMTDH2FhqseCLh+Oj2ijm
	 gX7TEi+XiE5M8nLLA742+l57YdKLOLwf3Y+R3HuqrLb9h6V9DpVt0MYmB4tIY5WP5Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="krQ+l/o2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB80606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB80606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV3B12047333
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstu8fp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f72c98ec39so62786015ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=EkShOsQddrnt/1R1a1WTbSHSilc/hRSAcPsZPfsici0pQrIpm+zEHa3PxQ2wnLAkv7
         +9p6pIUMqJIoMqNly9kERIqGqYoS9ZwParA7Lg1mIxfgKMZBwT9FhqnL8oO/YCSd7mK5
         Rx3us+IE4/nDdCMAEpPg51xSU1S5qV4XxcUWgewlZ1R8CSSu4crbqTtZGRKArradv8e7
         2HF9t5BRdaHvoCA5lVesW/Og8Z1pTUQmWCum1Ypzhd778fFS8uBNH2+LQpcyVfLIBiGA
         a+iT4sS2dACA2L7XOIkVc9vAcZZg2yCZmdRKPwsxoTFmQzk0oBNFElj8F2uEbnOpVQXx
         uX7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=LF/FqFPOHgPEQxU8rf4p+1KJKWBGqpTHoockqqKj/7k=;
        b=TidwkO5pYRZ4mCKU0Pwi8eHzYUNl/qgWHRc61nNQDHFGSbbRzhdgqFHPhY0nW2JVfA
         99cLQWroVNoh5OyL3vkiwaRsf595Tw/ldWc70u3pDZiXsdZsV6hyPWjkWxc9VYualBo7
         9WNf8WUxSCrjGNNp8DnnTwXbjduiDFtilBwi00gVolplzht8iq9NM5lCJ2gPLxVlqZMa
         mbV92023mcUE2OPtfMW6004Tss2YfWSjjKnh5VDGwt84QRWddfS5u9OyAsFJhZHq6Tvk
         MVwnZBc1ePAd/LM8pVtMr1zJ5wouY+GCsIQ49onVKb/uvIbirSYxfs6rMWlzr2UytUCe
         btNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=gTfR9QubLLI18fN91LAJa1qaWM3MRe+sHCD8r/gagwfYhxKpouj9U2S/VuT5s3p2ak
         PpyQv0pRAHNqKiQ+4pytICbT5vE7GUB3RXpdvsdG4M093eilzXzlycuW91ENNvf6N8cT
         JdnRQTwgxaZaDwMIeA/c3CrUb7jGtQ2na4GK7HRdAiYo+HKYod49a7E0CbImm9G02A3N
         UT8/6pxcHaTch+AlSiwuk6TCWZsMSPPvhO/jREPaC8SrVupixHIAXvhACKcZHRmRnVgL
         s2EvHiJjElAYmP1X8rpNaSdzXHZolDGUsgIQRU9/acNK7XZ0uIHY/QuUhSeyePOArZVd
         DiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=MAuQ8cjDX+5aDZ4WxKHyffPbtC5tShvOin8LBBA4MzLO+/t6oQic16HGWfPgtKuvpp
         0Tr3KWJQeBQMksQSjMh5wbA8v4LvXTgDLmsnbU0/gVdqqSps18cpxeeBtYrJjrmHcBx4
         giHj4ZTO0OinvlvT4SZEpgyouQ+waW/GgUHlvn6N43SGrv/vFosmHmPLlQhM+z7Vh92z
         1Ud5uxa9RYJMfeztRN+RK+eNX2f1jtKgHJVtW2GJPs4OimboD+fw7+pgRl0m4vFEftmD
         0bPjLp/AKQtuiwq+cTnHXjFhCGTlNomt6cNXvOXpUSe937twFzJ+B/hsf+in7AWvhEqS
         1MAA==
X-Forwarded-Encrypted: i=1; AL+hErFLGsn4PxWvJ2xs0gcoAsplDuBsquyPZYjv0b3GgGrh+j9Z9tgl3NHhd/GlnNRkyT7RSMFxDmNn5APXN7Fu@vger.kernel.org
X-Gm-Message-State: AB4q+uHVq9PHoVYVTINcgBclX/u0Y/b1+MtiTGbgE74qr5h+x7BhIPOB
	Sm2JsJOGvOGZSKC/JYXaGMjcBUhEtJRf1V69nXX9EAjD7ICQKA7zLYtj66nHXWPtPQrBudKsSbj
	eH4PiJNny36z/sYym33s01J4fGydcK8Qe4ibBMeXsPNh7ZVqaeoOEEbwaVqnfULECvBO+WhN8zd
	UileFx2TcG32TKas/0rUIJSBnpmFATWU4mkaiTSZlJPwk=
X-Gm-Gg: AZFdTZep9JI0TDfk/Jl03+ESZUk8Gg/EV/+rusRRvam90XIxzgdoZ/YKidAWqbfkTLN
	B90unKp2MSv06WWd/XmvGo8A342BD8wv+CT3i0jyBEWETsTu0gTrPH3/ZjQzmyVEegQZoZFsVdU
	O1RcmO4gnjz/GaFy1d1pVlBPy65zijLbS/yE0zr4+WM7aYT5S1vVAbOdkKzZuy5jXZ89mA
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969495ad.38.1798558652984;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXyHyCito+++d/
 +xC81pjwzTvimEldQ6JCAPFawdh7hC5W4nkJT23Qa6xxYFLv9dkm7BPvx4RVcd0H8Ac+IauqFCs
 vwhic6FMeEeJZE8p/3rK/ykhNY+fgKE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX90Yx48oETg46
 oZGjzwQYfa8s/RNRt0OPbzx2QxeN4IN2Bg1HgU/xv+hgYluIQ7uZlmsu2lU2k+u4QiptBnENPwY
 o3EQ5D5JQ3dIJ90Pg/7Ax8AYFQ9mX7yM//Uv+tq/MZwZiMGcjYJJG2gZd5F9NOxLQwhk+Mk2keW
 AmJIFKJ7/Oeb8KX5euEsxKuhE/d3IDe37I7IFiSMtkZKtFh6uO119l+6n/2/1rfBCJZvGGda+m8
 kxAQhVyu5P9AJaeXxH+lUP/QzxgTTQeb1I7F05V3hOjcC7yNdE7oh1cNETz2/r67aqB84DjlS6z
 GHYVzXQeqs+WhqgNkFSrsuJ+EqzomIKZbDSThDa3XVoMpr1CEwWQ12MHGKJo2lDlXHMnXdaUvxq
 sYlpCmd0gCrh6xaQElQn8+5MFSPzSX7VgnBnMt8v+aCJFeQOsMUGWUIoAFyvZbAl0LUPPJl+z30
 C8JsGMrXA38J2BAp4YQ==
X-Proofpoint-ORIG-GUID: dy5UkLvoERcah7iVnntZvX9jKpGO_mmi
X-Proofpoint-GUID: dy5UkLvoERcah7iVnntZvX9jKpGO_mmi
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>
