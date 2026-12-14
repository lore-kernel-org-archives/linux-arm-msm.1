Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261382;
	b=lM82EYau7tKhqUSqs4SMXD1DbW1Vnqtpjv6afRVaCLoHLdN24rNiPaa/m1yIuBeqvmjd
	 BSX5g5E3wW62OClY3j23VRzvFBB9uE74486slRY+Tnony0bZ3WFQohZqVT7XZzxLZNTfH
	 2XZ9O+e4jyz7epDjhPZUmgvrCx/bzL5JziV38JE5luAyUMCyenm/22ULtX5eykGd22HF1
	 ERRX9b8MToiXfed3J2CFOytyGqoZ/asVx4SopOrxndk/aZmT6CsH8as0vQ6Fm4MwL8tko
	 +QdOxCk5wyLawHIDwSWJokn3SQR0nT+FrwTY+njYIoVVGe2Ee7O6onRqIck02WM5xyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
	b=g5jJshNPkGQgJlyqnFuCvVdP62dQZuw3JKXRINfS422GCnzm1SSJEBkrHvE7MyKNObFE
	 Aje7HGPycqyA1FpzXJPGl4BZ2Jv+mYnlvwtOTrgIkqXWLUBWto+xR9B1M6UK8FwwEiMjJ
	 fd/PntomJ4ubgelOvQrVmtlvJHoKSRZFpPdmQNz39/WOhkb2E1E9UFNGxvBkIdI6XEF1r
	 lShfEqaeLjDrMf/OK9HPBxb0g+qcT8PVdVKWhZ8oc/1SY1HRRhVwx1jubfvOpRUG0Y73T
	 qjjBy4c1bv/vOEji8EuMz0zYt9HQLhU3jlJladJeq74qcMiCJ60zInfMUsvDHXdLkWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyJD8g9b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLHA64cN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9271606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9271606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyJD8g9b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLHA64cN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjv1f962917
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=; b=dyJD8g9bh9Z/kPR6
	X36/h4TaLUOfpVAcK7GVdQ6rWP9gFotpb5U5bytReRIsZ0CmHNhvHaHLHsQ4QAhS
	6HSRF4H4hP0cecKbWSxDwbG4Tlscke6rSKyHlMvqBryszdX+fMVhadgYd4EMyJzn
	VtxNfT48e4nGBl0yNSN9fNWj9eTEtuDzNjMaq5b0m9qFNykTjBXcY0j6YXlv8VbS
	EcovPXbSJWVnyn0lEqBHXaIp6oBEVq3ZDVtRSbk94BFqH1lUxSb1Vij/xJyusdPJ
	MuOvW3sWL/Hc4HZ6B4Cq/LE5KcU1BmI1OMfac8jCh0e/sKL72FnBiIReTi+0NyOQ
	OKlhwA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsju4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso35666195ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261379; cv=none;
        d=google.com; s=arc-20260327;
        b=lrQ9ZIgdyFnLQMtR89xQhatnkXPSN0W3JFSC6BLah9QHqyS+Qkp+oSW6yhQ7nHiZtV
         gST6dFqU3kBPnPTfDCyhcEA24c/ebm26BntKFqskTKaOxh6atXK5Y++xmdAkOduiGYLF
         pZHah9cVBiEdwuV5dxH8bO1SbJJn3Rs1Ar9VPny48+jyYOKRpc+P63vc3qwfGFDf2wXf
         JLen+JeKh6nHaeW75KvQU5+lUIvAMu6KYSeuG0NAjDhHSSSOLG6OhhAEYn4n78aPUpKN
         wGGpcmHDZWcX21ovYEbgAE/19H/ZckBZUwEPGJ9EDhGkiR9Dh+6vuLcA4LQcr280ZGC+
         9WLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        fh=zHTaVnxIX66Is1TxkE03WJiheuTu4k9FyE1o0/xgN6c=;
        b=QwWWcNNwoSojBCqdEXTlwHsMVMP4QQBZghMCNFZCp1JXpqmN8dinWaXDRFMeweXxGn
         VgLerTHShpD3nRHrbcpC/1Pn8rFodHZxwujSMdJxjqFdQdF3d5GdzLssQR1xGz7abUJo
         dJUqoOp4k3Iak/IKHWopVaBIh00XvPEOhOpDCQWd/fJK5s58Y+n+W3MWvCe6zMhjSAtI
         +FC5t0Jfelbic/QjKpWAzeqKJolMQc4CLTYTvjVuqA0TXd81htNE58LATTwmHEEVqLZ2
         F3m5ZJicpG6oebzJqYTp6NJTqEj2TSh+O4yFQ0gRYlIJMJh4XjBL9Rsd1GeNbZ2SvOlK
         ySyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261379; x=1797866179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        b=ZLHA64cNd/maP54MFIdMOfxrsMrU2U/wOMF2WJVr+9X2iMm/08h2hWOHA8obT6qwkM
         wNO8/Td0M3YRu5LmFMvtBuCGPCY2WjlZai7jxU9gvvkdNP/URaVohX2hn7GbSkLgY0eI
         o+3DnGXalAXq734FRDANV0xFyv9DylwDrdEug0FMnmXngF85GFjP4zUO5LxjTTVensvu
         uYWF/W+2Wgk54yaZIreinmvLv5BvgYaEMR8WIu8y1ZKcwQZKoqt6NgBAyJiNwFUtI4Vv
         LbBcFMZXCtzhtsGGS6N/WuPLvVMrK61Ai4gY1DsvGBDroVHPv6BnxqrY3scQTmHpbtjn
         bYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261379; x=1797866179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        b=Zr5gCt32dWltmfxOG2xZpzMizTuqQIbCYCmWxzkF6BUv3O0vsZEVSkCGM5m0GAy6sT
         E6dznZZNps5Hg+G5VNVvHvIndAkjyI/e0468igY1CJPJWzgNPodjWEXLMSgBUKgNfb8L
         BVOhrjpcwexZZzE1ae/OtzkG3HCH2TaDUaOJ8vhfUGiXPrrqtS/fWTSghadmifTGyjvE
         ov5WXeLq+JeS3GbDhCKeFU6PXTXmPknpl5Ju1fKEhNZAOPhdEdKVxWsBQd67g4yeQvPF
         +f0bXrRMB9hCP4bl6xJK8YcgGRrjxDnYRZgH88rFGtNEwPacuQ8XsSqXWaQR2h5fYJ/n
         +Gqg==
X-Forwarded-Encrypted: i=1; AL+hErGy0+MNvo+jH0RA64bImVRt/wTaFn+X9VsrwF08oYnk/+E5ZCeRIeAQ+uJQkmKewSsWfb8K3w9CNKJxB51X@vger.kernel.org
X-Gm-Message-State: APuU4Z+OvSwfIopqep7N8iRAHWDvIzT+bqtyNpfB31mzuj9v9Kja6HoL
	PQWqulfw6jfMcyVi1lWWIPKQ5OMocOjcfdwtv42sYF6mfs2sHs8t6rucosLZMfLHfM7Q4Ps7Hob
	zytwSkqd8JWTOBFpoSZx5BfBAK/OwOCZOGsVCAS0zX016Xis6FwWBpz8vVRYpbFYIRyWJ646jPi
	SralDwvdAnH53WBCi/77QEJ9dcne3e13WriOB4VJE4ynYS0UXdQg0PnQ==
X-Gm-Gg: AZFdTZfChsiaAdZGDoO3iRo00IpffLWQ8MXR3w/W0RH0yUqxYKxHnEUq0jO8d5vx0wX
	TaHR6sLEcJ2E2qltcQQwyNEyQq1zqaNRvUqnRTZMxSe2I+ZF9fv+iG3TgG2QixI/kB/3BOsOq/o
	l62GF/oA2C205j7PoADTN5j2iavBEcDCSlf6Zd2T+gBzz3/DfSqNR9w9xDwm8pQUp6bXIN
X-Received: by 2002:a17:902:d2d2:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f49f57a322mr62913555ad.11.1797261379021;
        Mon, 14 Dec 2026 07:16:19 -0800 (PST)
X-Received: by 2002:a17:902:d2d2:b0:2e9:64b9:a330 with SMTP id
 d9443c01a7336-2f49f57a322mr62913185ad.11.1797261378547; Mon, 14 Dec 2026
 07:16:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com>
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:06 +0100
X-Gm-Features: Aa3M54qJ9StWqHQRQUv24r1jgmeLsxf8rE17lXzEc2FwzI-uMqKGKqEWR8qZ5O4
Message-ID: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Suyuan Wang <shyckless@gmail.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, konrad.dybcio@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXw2mJYaEpMnE3
 DLerP0rsBtIngT+fM85iXaI9upGiLtuZfcJEkNu9P0HzTig5cpI0B23SJ1smXg+DBiayLGOWan/
 gnc7GpV1m7X0KRMhklu58q3uLDt99ww=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX5mZGmdnkCXqb
 ePRYIu6pexXmcNXp1ZYUWhqchy6OCdnzMEat4/fzTpphi4Z+2Jc/bZZ4xve7Ca9W51ZK3H3zAHW
 B0aPpflOup/Fk1TBGxpB1I32pu2m6gA52fArl0YrAumqyVXchjV8RY1nUJQkUIN5fjTWZoki++3
 1ZyO/iHk1KFJssfKPYPCM82mIfERoZBivkEsiYAmQmd2FcRbxOHzW3TRf8FV1fckC867qFNsT1F
 lCuv+9/Ho+oOgki31NR6sIcbUkHMm9ETsoJrTnhd+SUg/6Mo35Z4KBUZah0/kD8Pooukm/inUQB
 dvP7hq+2WD70vyMjl9dkHab9ohmPyMbQS+i1j5VUYp9Pik/j22xBRpzFzBSE/T2XnQuCDH89je0
 GKH+kGWMUKzGJVrKyTC9SwEnZhkhV5nbGvAsLA4fS+YF7RD+D1Dd5zYlnszzQ51AdhnBw2ulJ/s
 +gW6vPITNSkZgzefnPA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200844 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=Tc4twOOBODc1yNlsKecA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: EyJ_vRGW-z-ANEeKCmtTb4qJGxwcI0uG
X-Proofpoint-GUID: EyJ_vRGW-z-ANEeKCmtTb4qJGxwcI0uG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.com> w=
rote:
>
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
>
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
>
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated =
dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=3D1, sparse). I don't have the hardware.
>
> sdhci_msm_runtime_suspend() also drops the vote before disabling the
> clocks. I left it alone to keep this fix small, and can send a separate
> patch for it if you want.
>
> Changes in v2:
> - Disable the clocks before dropping the OPP vote, and drop it with
>   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
>   touch the clock, and calling it first left the clock running without
>   the vote (Konrad)
> - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed65=
69f@gmail.com
> ---
>  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba4..967843a30 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct device=
 *dev)
>         if (msm_host->restore_dll_config && msm_host->clk_rate) {
>                 ret =3D sdhci_msm_restore_sdr_dll_config(host);
>                 if (ret)
> -                       return ret;
> +                       goto err_disable_clks;
>         }
>
>         dev_pm_opp_set_rate(dev, msm_host->clk_rate);
>
>         ret =3D sdhci_msm_ice_resume(msm_host);
>         if (ret)
> -               return ret;
> +               goto err_disable_clks;
>
>         spin_lock_irqsave(&host->lock, flags);
>         host->runtime_suspended =3D false;
>         spin_unlock_irqrestore(&host->lock, flags);
>
>         return ret;
> +
> +err_disable_clks:
> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> +                                  msm_host->bulk_clks);
> +       /* Only drop the performance vote once the clocks are off. */
> +       dev_pm_opp_set_opp(dev, NULL);

Please use dev_pm_opp_set_rate() to be consistent with
sdhci_msm_runtime_suspend().

> +       return ret;
>  }
>
>  static int sdhci_msm_restore(struct device *dev)
> --
> 2.43.0
>

Kind regards
Uffe
