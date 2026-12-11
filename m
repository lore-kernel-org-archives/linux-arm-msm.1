Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980072;
	b=GCeWmY9rrRR4gmmeHEFwDsR59gUuCFE8F7DI75bSltnncF8rFSO1M3dmjiP0EQeHdY+o
	 VQ+wtgiqrF1OJzK29IZ6mtX7UJBmuw+mHxqZcbgM4j2bgIehPGZh8H7xOlfSn78qZiLw8
	 4LLBaGsKtik+exipjrR+WAC2U9vfFKJuGRDAE1FedkwWBxkjm4E/E6u1Fj9VEkeZsrYo3
	 PbGr/YIig9K5i2pgWaRltY57IJ1exfrkNaWIpTr9g1Nya3FT/Qxria/kSzf9McrL913z9
	 7UtVr1wr+t4P6W06y2zYtT/J+UZwVdOfmw1napse9t4RSK1OvXc4YxCJ9FV7eOMRmag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
	b=gN0KXQW/QSIEhJ2M+VX+NwTsY3tc16POXsxr7D7jMToMjr/C9HU3pT07w/N0epemCDXs
	 jnmM8fgP1g1tqoigSquyJh1f2cfemMHsEFGPMSVF59TIciQ1zyJSKdPxClseiWTmSaU2w
	 Pn7AftGu5M+B07dk3UVsbMxHizWo/fBm23kK1FcEbIdSOXXBfPdu68uZOZuE5RtGXpVtw
	 YVpew02D6VVowbfVNlnERE8vV7PC03MrZgCCZ7XfffRBU7XMXHkOY60nHbTv6u0Bqf0wJ
	 WAoGDl7LKTLdBL0VUTdMTsmzk9mOhE/NuoH6OAIWdBJ0tIOMI8NcxtSJO+zy/qe8gWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bOBH9/lJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAED4606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAED4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOBH9/lJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p87K1473736
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=; b=PBXcG7j93uB6bN+l
	rjGAmcFjnath1LHLKZIrxV0HkADdNhd4y4H8JTW6s3Ec6nZMS9npdXs52Q+frx12
	dVad/v0sihkpAgy8rLZzMJoLaLfjOKjUZ24nUCWnydwLHJyPjLNfgSWlwkJK75pt
	ztL0TEy80jBiQ+r8NEDJQK19xq2acIDTXqawNCNP0azISglFn2Zi0DSBSM3J3fRF
	/nlqNBQ6SHAA+JEpHsZ4av1Vgk6cgRDwpwaZRiACTdy3w/YkWcscIJ3Uv6a/2rTW
	V6EHp3vJ/bfeWTtNAYBUKwUtAG5meJ8aFskQTYxqiSxZUjVVN4ftdTGI+sIMtGDx
	OMXlGA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0jst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923c287b30eso12982826d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980070; cv=none;
        d=google.com; s=arc-20260327;
        b=m7yCLFdVXhKPXxbFauthHhbNh213gWiyM8Dir11VuxYzHngTpLWaVkscwFs/Ive7vw
         gBa7eKoW2GMr4CEHsTNRiqhufk3HcmNoqS+kb/y+FXy4MT+PG+v4U9Ghltu3y/EgAGSX
         Yr6JM4LZ4PY5DM/FUVsM91FycwpLMkAHdT7bZuWsYIdEZ2jqDnlQUfHpTw8swcxo4FJr
         U6SIXM64XCqRKtDe5vDSDUqdR9AG7zPyhX7M5iOC1yWELRlVXFYV3sqO2wRAV2KuV+2+
         MNd8ixIO/Rdrititm9IkTCewtvR2Dcx+bUzvSqGFJj7hblCE/K2wfBQlQJWlkKuDEmwA
         hbfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        fh=apj2VRHTEMhumjXxmGrhCNwQOk1BWlGXSzZ1wAV/H2k=;
        b=pdLLrYNE/4jbnW47AzkkQO8TpDVFBu62gJ8EPsbU4WvF9c4cR8s6Uh2fthbCzxQO4z
         XQqNn+HuyHmOrZ2XxeApIz3lMUoO5GftXzA1TqOwOvsdcAMILuIlSbmvp6MlLAPkvjKq
         PhYObVWJjrzJ5YtA1FnJwr6ZyF8A7G+30SAhOnhCcPrmwY0vW5hqdivoT1Dti24T86+D
         hC52FqsJ1OGIIX1BeJBEmRvuBYbhkISR7s5owrtTH3L+RyZCoFNOfUGOqKgSe/OwOqs6
         t4nrsUDJ1YeQwXP7gfwfMKnIKZ+r4jS1PLNg1LqJhs8LhloYXL1Odrb+7i6kxQMoyXQW
         So9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980070; x=1797584870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=bOBH9/lJoF05/ZDJbtxpz1Tm/Rx4kQNCK7acewzNhnZRDgOfyiTf4a/iYL8LGxHtUW
         nOUSjVMcgD6pXCsIXfiPa2NkWjuOBw1wCdzOC01q5U3jrvrzfdIyOQrPDyUYgtPii43V
         YuAnOoD+yPjEQFQVoLRVmBrFJbSM5UHcD5pLbmGUh06xBL77hHnth2Ou2dxpQhLKSgOX
         Mwd95C5blq7YcrH4ziCJPeDyH5QeYHKh0zBjsdyeeahnMCbV5c6X/tULDu6iqrBgrhjz
         XIFoBPCzSQbzx7p5u3EkKuzDMeSwtJODa0vL8rqM+EfXQTwdTdvrsVn+mLQg2Fb8Bs9h
         OBPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980070; x=1797584870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=d3rA/fTB6S4Ps8TUNBD7wKNsyQSAAywJ50M3g7FnHRRy7tHGFtQwWbFMRBpmOyDpae
         5O7qA+UbNadFFCzHwJiScvZKJHdC3I4Sh3D9ikgyPkGO03zo6p5y5BspSMll/Yz3G36j
         2fJzypvVHfAkvjWw/eyZ0IR2IsjvkdfGiorgUywuNmXGRLoI0kHXCE0tfGuL3r+mKCVx
         9DyLXKwS4qEnSqUf+nqs1GtmVExps8d81gdpW5LAb2l9BdwSY4WpodrKsZodujL4o5pO
         kY1dBnZzocFeTaW1rrTCTxkeFJXLGR5GdDXcE5QbxW7UjMpoLnIeIBlMlMXXNBmQEDTG
         UQLQ==
X-Forwarded-Encrypted: i=1; AL+hErEDww4ChcPzu6V1YQTjVIHCT22JJ1HoqVdlWUG9gzStEOp4hMcq6D1v6K95hMCdFLc3S1XEkKCYmRRBV8vE@vger.kernel.org
X-Gm-Message-State: AB4q+uE0HYlcmTEXdSYfosfM8Pbn5rlRbxqlcF/T5ECmVeYS1Hxm5jXn
	JnBcW/Na62cDXV2NGTQBRqBH/LhT8SsI55mLd8A2PK7rnwLDgUiobWSKfToqupK1DqqU0lMkzSx
	fbzbY8IBWwUnlIVNfk1br9MTWuesKlpK7G4LFO5R1SBWrrp33gY4YZ3Ym0VL97DiHbA6NRehqBF
	Gsr7Gpy00MOf75Yi6AgrvY9OQxzdECRecW1nsBwmyJH9k=
X-Gm-Gg: AZFdTZeD09ORW/7yjg56vMQG1hrcn4j0qQwgzdvckuaRFf80TvB8qRpftacCSbJ/l8p
	swWsiZXCpV3mv/EWxKaCfl6AbPtEXtE//Td5v5flZAyGELgxgGU4Zpo1a564Xhk7ydTIcm+Uy6K
	5q7+JPnq14WvqbbSFjbuePNocMY3Vab98j25lRIMdA9klz9R1S4x+9WL/XOVPuFzSyOHolTrIu2
	d0z6u8brcaXex9Tk9D3UIJL2aPNHdoO3gEaGaiBxhjziTAmvZlSgv+wId+tmko4kvSvhN2NuIA3
	anSyiKSGvw==
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id 6a1803df08f44-923e5280815mr25998836d6.10.1796980069528;
        Fri, 11 Dec 2026 01:07:49 -0800 (PST)
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr25998386d6.10.1796980068935; Fri, 11 Dec 2026
 01:07:48 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc> <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:37 +0100
X-Gm-Features: Aa3M54oOuMK3St7EqUU4XGiVD7C7fGV_S3bUUiVjpgu6m_s1wVgOPbbV5tV4LrI
Message-ID: <CAFEp6-2rKM5q4Ntmu0M24igO=dDdnPH3RWK0vvfqE1f-T_NQ3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Alexey Klimov <alexey.klimov@linaro.org>,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX3zS89nytgYCU
 8beColimg4c36YiWaxthl8DcHkcCGUGbqYjC8Cp6d9piLiIfPrTOhZYwhMAaLzK5jl9ipjCrxSU
 HXyhl9PrHq7X/FZAlfz/bn5tbdMd73E=
X-Proofpoint-ORIG-GUID: KQsWi47-mc-Z-kqZ0nfl10jBvaHQDX3N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX+dKV5vZWJ7t3
 eEaa6i2mC8Dr2IMr//kkgrBae6kgRtzIIjLVy9clQZaSL3ZhYLKEfVbyjnGe+ymyggqyzPro1Ac
 XmA3t6PHKfC1ig8xdkUE/ur5AnI8QOMc84m3rCIcvvo2xaNEMXqcS8AWXopl2EpnLmL46b5iJy1
 0lTlKHu+JfKK2kzSem2MbPwdl6u8s29q+Pc89ejoHokeHPuHbbak9ZW2S+G9gRlfV9T3Fs/D+PT
 AFTiHJuhAa8EUMyJWcvMluFhV9wQ2LZAdm8zr3doN4OiBs0KJSZXujM+5ktszEHtbzI+uz511/A
 /NIOYpx7ejIjq0RpHq7SZOsNLAl1zrUgnM4FjnpWkGrfsj7m+NEQy5raj1zBOC5CmTF9fSiQbt3
 /Vcur/eYwXrbHFjG9I1y7BgnLAD7O5+BJg7ZW7fMK2tuEeXaEHMOawm9NfeMHd5Zfe/eR7RvXO3
 8h82bYyxF+kTo5uC82w==
X-Proofpoint-GUID: KQsWi47-mc-Z-kqZ0nfl10jBvaHQDX3N
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bbd66 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=0TDyzdgtnJGO0et78JkA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On Thu, Dec 10, 2026 at 5:15=E2=80=AFPM Riccardo Mereu
<r.mereu.kernel@arduino.cc> wrote:
>
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/=
bridge/analogix/anx7625.c
> index c3af88e14f8b..cc76000c0888 100644
> --- a/drivers/gpu/drm/bridge/analogix/anx7625.c
> +++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
> @@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *d=
ev, void *data,
>                 wl =3D AUDIO_W_LEN_20_20MAX;
>                 break;
>         case 24:
> +       case 32:
>                 wl =3D AUDIO_W_LEN_24_24MAX;
>                 break;
>         default:
> --
> 2.56.1
>
