Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248788;
	b=G6+Zat4hLe9j1Ab+1S5Uqwb69g/9YAf8VLEs4NWKtv6s4CNdf6eBBuX2G24HV2YwUIPJ
	 mXuhbb7862TWxMfr7KZKaiiAZ91auOqNbd+lRaHtPQBtGJf7MAGGsuJmUrAl0wr+1QkZG
	 t8IMx2y6vjlM/5y/5yA81w10/jLe5OWtEhWTY7nYAPpSda/vgTgbNn5zfYuELh57yyCBW
	 71eE9JEH3/Ve+VPfMbzvjszH7IUvfjVmuAlrVT31SHMplD/VApSUjatEuYXb6tOkNM/83
	 8ser0K1k50LFlnt2+39mHLrHzaZz6c9yUgXeX4i/qwqFJ4wWnEVpG3Y8ea1Z7cZhuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3WqRtyUnFXOTfs7DazqY76hMNYkQdhEHWCBGfCYUWzA=;
	b=QGCLWzGpJcvpaff1zA+UN/MLD7Aq7EaJcfH4No4yeYEvKqahwVdBr0dS10nw+YLaR0Xr
	 UPlPFxaU7syUtGJE6HWcxizsDOCr76xafpHSe2KC/ajpU+8wYKbjK3xLrkyQLTcv0S4bR
	 somQcwvXk9cyf+c3wLwdDmC3kT2YqQKk8Nl8XsICjXUzKp0/j/mP+0t1D2JEc62/gy20i
	 ++2DKRq34t+7MOLdA4O2Tiz7muKD7rDXy+CtgIdpXm5u7iqPR4SlNIBkR3cjGgXtS8lS8
	 DkKVgJqoEWx11P2oSCL/sk2VlQvkihurBaHO2B7CBKNbIQlP39P0rXWMOsP3vQQ8hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvUPJPNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POu0O8t8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96AB606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvUPJPNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POu0O8t8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKmJ3345210
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:46:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3WqRtyUnFXOTfs7DazqY76hMNYkQdhEHWCBGfCYUWzA=; b=HvUPJPNS06sKjyi7
	kQI+BqN/kN6TuLSPrzpgCd+SxVOBwrKSiDV49EGo/sq3qG9bPp4/5VQrvL/YIJig
	2eOIYPHs+85AY+XPmiz7dYVwqniBTySk+nQ79kyW23I1wm7s+MkFteWAVS+tIqnz
	scwVFTeTf39cPMimNghuxZH8xfrpU2X7yvJeABFEbU9VsDxMOBWpY+EYUVuTaGnV
	jDSMukxbb9jNaQ5byAEflt7YGhz6gkt9jt7l4LAF7viyhOz35weIU1jcgpBpXZp6
	4icLyv+0U+zAEJJ7OfLUSevEpDgTpM+cJ+OKzmU8hHER7GlDzURABKsUB8V2WFtA
	A4/o7g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr62h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:46:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so47702155ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248785; x=1797853585; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3WqRtyUnFXOTfs7DazqY76hMNYkQdhEHWCBGfCYUWzA=;
        b=POu0O8t8uOIG7bCmA74oJXE39yWVwrgD2ei8CmF+Bpcj4VfOgm8dw7h+OKmbfDcZlZ
         aImBiQs9/tO5RCmMSLDQU9Daq/joJl+1LNc6PJ6rormExT4SzwBjgVrPDZOe4Jw9cCG6
         +rEWgGSOTrgawwH8aGIbjBuPybvzwUtFljloA66I4Jx/BWW/af4WkyVZPTXfLBrBu1W1
         MFIkmFxErsOQgpz8mxbMVLFxO7E4nklc2LEIwwUipWo/ABR6gaRcrWnU/7IZ74N9t+Qg
         pril5/15NUC1jvH0yfCwCYadKWx0G6EnEv+4Pwx1+1bgDA7BUFA6HI6Yr9iVvQFC1atk
         64nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248785; x=1797853585;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WqRtyUnFXOTfs7DazqY76hMNYkQdhEHWCBGfCYUWzA=;
        b=BAYXQkf/6reiNmfxvV+lHNxgbl6bsBPNnn2p1UGJsC8B7mQ2JjSb0uPWr1SmAuMLnE
         dd1p2PhS7WehtUgxQ/vdcZ5xG+e+iuwnIMYyPQDw9tdH4gfAGuqyuP944F18eyvYmpys
         aqXyuQvqLbT6Moi3NQe0sBtiM7f4PkVU1TPX75Ah+Gjzppfb2DwOP3ZHbseQEFLROA+3
         BwKtuwVTExiIwdNYswz/OT5EfPZ0onxaZF3W8qS2cWpyHFPBmdIOtqHrO+V4YkB0soAy
         e9XkIv5OP9PAtLxJswqx6gVbDeV4Qg/Jp+SWWwF/UjdRyaovwSHHISu7XzU2hWkCyZeW
         xVNg==
X-Forwarded-Encrypted: i=1; AL+hErEPa5VR0hSmSLP+63cAg74Lsksf/DpNYlKf48zhsTWoo/NAf+pxwlvU/0uzE1xy6AfB/2BmXyLGiKwbkD3I@vger.kernel.org
X-Gm-Message-State: AB4q+uG3GOEE3HmCYW5bQIKNPQKkCTC4rukuv27tkg5UgDU/s6+nz2Tq
	aYYoLD6PsF8lJcTJX1N4FOZdqMlymSdUqEhIugqdNzpHHsBUX96YcI3LUWlPY5O4KvVydSm5xtB
	NJTmESKekvjPzHAtSLBZtcja5jBO1A4XD1sDkTwgvpXOtKzdde5j3sUsqEj9cvYnGTR69
X-Gm-Gg: AZFdTZd36Mm+T9C0rpehWqDkcMvTJTzcyqkN9umFBD6mxQ4CPG3kKNenpYfpBkqkO2O
	X26edKl+Qeg3hxKYoEOQaNBSDV78hTKCnaXS6p/l6lSrtqEszhx+wvRHeIIhEyeboiM0D4Dg3ZT
	5CpUQZzon/hq+epeLQ5YLzwlK7DajSRp1vp1xFDoC5BiagSGkftg41qYUzOGX0RRRAfOS6SblkW
	8goq4Wq6OZ7bQDCZGwmEORKTQvZLUgOdWHtG8CB+v0DEGj++FX2AAYoiTkmBsM/sejLApYNir7S
	w20TwDDwBPSKe8ziWyV8BYKR1a5VwEezuSZA+qXckkPDFIiZm9wPi5mjWWY5zGVwyDDy/z5gWgt
	ZzFJp03xJOx/iSZTwNwkdHYg630BGvItWOuaQQBqLh4wMQ/QB45+Z5CbmnP/HOWqfLcZM3u5WA0
	l2NnNleEgswBDrwHXKZvXeR6VLelLByEY/aRWB7GZcGedLToJoyr5IaVkIbGoAGp4Tvr6gg0o=
X-Received: by 2002:a17:903:32c9:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f4a91f598amr47948525ad.5.1797248785394;
        Mon, 14 Dec 2026 03:46:25 -0800 (PST)
X-Received: by 2002:a17:903:32c9:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f4a91f598amr47948205ad.5.1797248784888;
        Mon, 14 Dec 2026 03:46:24 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9bd56sm41313565ad.59.2026.12.14.03.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:46:24 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] mailbox: Don't log an error for a missing mboxes
 entry
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>,
        Peng Fan <peng.fan@nxp.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
References: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
Date: Mon, 14 Dec 2026 17:16:20 +0530
Message-Id: <179724878026.3281575.5614895059218601249.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248781; l=1652;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=ft0BCHi11BhG0amN1oZC0NkF2qu6TeskDKhToL+qvC0=;
 b=D0o6yCqguoq1Llkf7W3mPF4Eatf1GQNWP3e/+dACNO2yyvWrsblB554vbpu3P1MqrNGE2SWuv
 Bjx2n+WgcGBD7EiRnrgIW27vV1K3Miuzy62rPFtGgU4nz4SKwI+5mBK
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX4dWLVcqr+Lwd
 ZsQ55mehG05ESQQJNRDJ8zNHNtauCZVOrnifrUwK3UTXKbWnqH2k4G+ZBq8HS5EPtR2xqJ2xiUz
 p/BPcTTo9Sh/4n3n3rzVG7/qsd8mXZlO3X81gLqrrUJawG0L2CqF2kxwRlbHNaQCwt7nbSIgnjF
 eZiNivXQcHWNrqJo3wm8JXi46XMTbTLhdTwAKhKRDAZbHufHtNnXZamW7LD1vB5qWb/FvWvP9IZ
 PlylSdh5/Io3IWuQ4DX9ZPk5jJMb1rj2wUVBD+OGpaCNfS7qD1QvLxqbCw/UYt2oAYyIUwjgC0T
 CipNXpmwKiaoXUbhBNgCOwEar6KhcAm6gLpWBuGDWVPS6Ah9XUHQSpCaSWA4f1dhZOol8Oc/IP1
 WonwW7Szct89SGETGDPOUBTd2n5oZ0ZJvqCehqR7OsakAbXABLkPRpc9QFnDKRqX+YPqI+5FZON
 ZdEp+7ChdziZH/zNyGw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd712 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=cvnrTxw_AkXQjGjoqu4A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-GUID: d9tUZqshjKO4sewfzmHijDk7iKQGvf3T
X-Proofpoint-ORIG-GUID: d9tUZqshjKO4sewfzmHijDk7iKQGvf3T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfXxGjNSaN6ytmg
 9vKzJYVEsnS/ccykhwXFbWx38GvRbhBslaHlbyT9TUcUg7qX2dsrpP0VyyEKZbnk/TDBTp6+4um
 gIQQSfoo5m1K5sU8r7hYbhzmu0K99Dg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140046

On 2026-12-14 09:18 +0100, Alexandre Rapaille wrote:
> Since commit 8da4988b6e64 ("mailbox: Use dev_err when there is error"),
> a missing 'mboxes' entry is logged as an error, although qcom_smsm,
> qcom_smp2p, qcom_smd and mtk_crtc expect it and fall back. On msm8974
> every boot prints, twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Log -ENOENT at debug level again. Other parse errors stay errors.
> 
> Fixes: 8da4988b6e64 ("mailbox: Use dev_err when there is error")
> Suggested-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
>  drivers/mailbox/mailbox.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
> index efacd24a085d..d1389808045a 100644
> --- a/drivers/mailbox/mailbox.c
> +++ b/drivers/mailbox/mailbox.c
> @@ -451,7 +451,11 @@ struct mbox_chan *mbox_request_channel(struct mbox_client *cl, int index)
>  	ret = fwnode_property_get_reference_args(fwnode, "mboxes", "#mbox-cells",
>  						 0, index, &fwspec);
>  	if (ret) {
> -		dev_err(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
> +		/* A missing entry may be expected: let the client decide. */
> +		if (ret == -ENOENT)
> +			dev_dbg(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
> +		else
> +			dev_err(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
>  		return ERR_PTR(ret);
>  	}
>  

Looks correct, addresses all comments by Jassi in v2.

Reviewed-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

