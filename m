Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033067;
	b=gYQ6i09HDHmkbPaC+ZynlIsEd6tpSJTYRpL1cseXqDSPOE+QsA91wyGD2q6kczFTNsIj
	 Qs+Rld5C9/VgZOyKxIMKHpGKQdmbDI9ZGy5OcSLTc/t6M3NEeEECvgS8G1VKnhG8cKpl4
	 3v7H4AyxvqbDDSW7D7nwiixiNL05+vQjLOvXhpO/6SQ8KAbr/CUNBcupzUQVVjpUnLBYf
	 JDkJYSTX1rbOKsoJAsRVYhx5DdZeHoOe0GInI8CktU6bULRsvSxBl3TROIb3PMbWEqqRq
	 hlDS+kKpHtGm9IXtuO39I/Rhj0z7kutCFxppFYRX/E1Sd07tW/UfGpr+EHsaomP99dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
	b=ymU6o3AVwf0fiy4oC13QCXVIDh4JVQZUSA86qo8cdPcPblRbN+aUaIDAHTI5Dc9RWVxW
	 NTTeZ/LdM4f+9xoDQ5jIKs3T3anEijiAsGw5XogEALUlA63EzICVVDSUhXejx/4YmlOmL
	 a3IHRX4uafs+BfasMA1E1HQbtMU5Rm0NCpAbHBQoTld+FlwXHKfdtNOQJqN0CjXF558HQ
	 aPa650KnvJdlHZxUi4s2p6a2lxwTiHCa9y0/Drog2KyBfBaLakuz8VRID8+W+smcX2rDF
	 UFmanvL5IpVs7AwuJEyCCByk3YRlIon37jKifc+0uQ6m8JljrOox21DRX3pf8Z+eWog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu8SqUC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHDuSbFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8B5606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B8B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu8SqUC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHDuSbFk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XeEX3935037
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=; b=Zu8SqUC1yVHD7ELO
	Yl+zBYcfWavhhJXeH6fXsc1mRHd4T2526gX3OXxHpEAuy/ycQ89TsWy+1FoSFPRe
	TODTpIG7IXkg+vGG7S1dC2nc0y6ci+PjPGv1r4uAhyFoeuhnpMq668iN7Eo17TTC
	Jz42Bl6HN8bxttvQZJG1mBXDgPJkYXo2jxviYh0+gduhMkT3Del2kBrrS9qjos+c
	bQgBZkBLR5P7ZUzYEoSkYSERXodEgfrbXlD4aRglM6vTO0wnob77DlG1wxosDsHa
	m4RQEq6a70fli6ls57S0j9u9g5vccDfTm/jJUV/xMYWq9jg7nffFtFnQThLI6e0h
	a749/g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj86h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:04:25 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a0688a43d3so7461696b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033064; cv=none;
        d=google.com; s=arc-20260327;
        b=d+lXGzB9jweRRzH2qFXnbSB8TpmmqgqiDRszwCw5l870nqjH6JbnV8WDTkj0Z1ymt5
         fh6WmgywspVYI+L11Jt0sf3XyiJ+VRPTcg2yDF1gUOJRi/5n1o+0yY7pzP+goFgfmN2r
         sEREsZim0DnaE38HKK/utIMjm5XKowZrgMJVPbAcx7tgg8okc5GNnEKlBGgR4VU8uFch
         9vjVK+yAhjCGibRZP96W7yVyNHqcNnWWaOxkKGxKbFhau54dp03HV6HNRyINh8jQ2ROJ
         /LVIKL77d79ZV+Glt9bIIImf6e6xpbhUoKSQWrrRy7jcChs87WOn7r43ZvxkOn8XuYE9
         6Tag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        fh=KWbUdrMSM+WUc3cQ39hHHtm/ylpFo3hEvqQojXwmwbM=;
        b=QphCpR3ePUTIBjlJyWPEX46NU1cK9BSZTkKjpSt748Je4p0HEdFxPrxd6NF1dsNWyZ
         aLYdQwyXzKmsF+RJonmbId4xob5GHinBojjl4g2K7Oxw/74Cgpy1+d6MbUopWkonRNgT
         /VIbD2VNPC7eRits5/dKmVly19pyJaWAW/cz3IpKkS22OAkhVKY4NIJRFaCDeZDyq2oe
         GfreZz0qVJGBfrgNYRzLjdCjD6zWL9ibbC+yF9VPZ114Xm6VH9J274wVfMYWyfiECsIi
         5A/9xs5zGC/PLVC9FvAb/WKTuqLMp9o7psXXmRVEhG27+sFneDqT/mw8RxkRPwsZgvSV
         IPrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033064; x=1796637864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        b=ZHDuSbFkmVmIauqrsmtgzRplq3FlswQcpNZqbLYf7msnt++haXBM1VIc9tmL+kIB+0
         g4plH29sZBsC9UQYCSSEXvy+ZkgvoQN6dUtk0JFUM6uBzME3TIHjXYSRIFs6GkdnLIce
         s2LjV0v27eaQj+Ug2kHQ1Z6hCinWOUF36mKVYQUGTT8JQTFNP//318HtRIQyJHkxeHyF
         sKRb6dwo08PGNUefhZSr2wcAFPxiShZmjxkme5tiMtKIAgMPMW4NfSlFJ1XscRmHNbyn
         E+odSOAx3XTNsNVdkLSANSbPyJUnYZ61F9TNz8wl3I5bXh7C80NVXQgvVDvDoVUBtaqC
         JpfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033064; x=1796637864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        b=LQEymhKvwTzUWM+KLz7B1ngWimJFVAgxUBVlu82EqD6DcVbWivOZ5nVtO72DFIyVsn
         j+uElEsrLFoohwymSIcHCPdoXE/oiIHLPJ8yI5vF3WfPjqtD2KlPIEmPXE88lF5IIhoi
         5hvpj262t8v3W1xVQepv+Bj6vmqXNUZl5Jc0YELUP8prIT2H35g0cQutCvQFdmVjf5dx
         NgyDGoJNTn2G8MbZlynk71/zDySxoMnd/55b4RduCCs+uBC/w1CczZ1SWoHSfXLjx2bP
         8KuKnojZwPQztDJTYHahzBjnP+sGr/83kgK4vOFvmd69VPI2zftmEESYGa0fRKMdlEY2
         DKXw==
X-Forwarded-Encrypted: i=1; AL+hErGn/Shkqrp1qzVvL2vvZXBJ5hoc5qwMzHXk8slTwqSwDerrfFm7l7NpGmkQVulC2FSh2L74cz5hx0fnjoXm@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nfv+Gf3aBHmQIm1vdhBrPC+CXX+A1uuhDFwMlR49nPjPYI0xS
	SJHkXzLkrWOpHvmoPmX1nPwmVGf1fNIgJoh0jWs46dV0LvNFa/3i0cAJMD0vbjlQZDXcsjnwyj2
	PAbd92PC1A1aP0oKFaWQPtolz/lMGXIYiMfJxZA4i/qg32SSorfNNOQzql4B7FfWV28XKfSfCic
	i+yYEoSJx4r3Rdc8CIq/B4r+y0+v1WrbluwmYU67rq4IY=
X-Gm-Gg: AZFdTZfYeqB3B4FoyZK1xhn+oBgIunxGVeu418zZye0XDoQBIGQnyYUKipohjrMXRl3
	Vn5hPvU/9Ir5tTDVhMEZrZn+L0J1LU177HhTn71O1ar2WzSslZT6WrsuWcRAYKmO+OqaFvOtKB3
	DzsZaISzGm3KNkxltQPKoRAZ+XT05xRUWqpZllqWGF3l9r3Xd6kEwWEd2hVA==
X-Received: by 2002:a05:6a00:230a:b0:8b6:594d:702e with SMTP id d2e1a72fcca58-8c87d805b36mr33399145b3a.53.1796033064316;
        Mon, 30 Nov 2026 02:04:24 -0800 (PST)
X-Received: by 2002:a05:6a00:230a:b0:8b6:594d:702e with SMTP id
 d2e1a72fcca58-8c87d805b36mr33399102b3a.53.1796033063680; Mon, 30 Nov 2026
 02:04:23 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com> <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
In-Reply-To: <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:04:11 +0800
X-Gm-Features: Aa3M54qOhRD7Qc-wU0tsFAvEe0gxc4v-yyDHPcdd7I65vYMiCFCyE2CahhWvJdY
Message-ID: <CAFkd8hvTWCmqvi2yyHAXdUjn+7vgY1ED7WNRRC3gbK=xsmgWXw@mail.gmail.com>
Subject: Re: [PATCH v5] ASoC: qcom: audioreach: support multichannel PCM formats
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        mohammad.rafi.shaik@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6Dz4SVJnx4o5
 tutLenCAXcYRewjJnvj/hatLIvEopoo+B856a2QXF3km63sbUpYRfuvChl6a8ySnhX77RDeW2df
 73Lx8L0fLYyAweSmeZPOeuPOZowMjC5AXpQ0X6vIbxeDaBRCc4/AU8xrqTszXN5LdqId/AAVodh
 sqI/8TxHituFhikegfHIyn+bV3IMdbzPPMpZ39SxANBYU/akvwdkZs9+HON8aYAbQnkMgXVmfUn
 0GQ/XKn98jHVXncuLRDvSW5Be4+naTMmGnP6ak6F6f12BhfrK1vepgSGJ3h3E05ZgufPzF8vd0m
 NdMowW2/mQ3hjs3w6hq0pF1EAPTnxBpbx3CHv6ZjCPYJC5m/jjTgp0ALxFPZTVQMyqzSY0OMfzJ
 i26W7mMjZ+oXdHnVSXouRmMnwcl1etOPIVPYoBcBwdxHjadoWyatavi5I136jT7I1TAMaQQhRXV
 Tlrb5Khm99S5a3zs3Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1rh5u297LJt+
 o9gb9k23tKUd0Dr6oy+0H+E1tar67bhwr9dUy+nrfIgj5UEny2zZO8C3y0PqNe1pMeIf83nuv5/
 m4/qGq9HIjNzquclXyEgTPnqN+6z2vc=
X-Proofpoint-ORIG-GUID: iXPqWl6cTl_INxWn_5ggXEnCOCfWBiuD
X-Proofpoint-GUID: iXPqWl6cTl_INxWn_5ggXEnCOCfWBiuD
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4a29 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=_LpRk2n8-sDezK4FkoYA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On Mon, Nov 30, 2026 at 4:43=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> On Wed, Nov 18, 2026 at 11:18:47PM +0800, Zhangfei Gao wrote:
> > AudioReach currently rejects PCM streams with more than four channels i=
n
> > the PCM and shared-memory media format paths.
> >
> > This prevents TDM links that expose more channels, such as the 6-channe=
l
> > playback path used on SA8797P Ride, from being configured.
> >
> > Reuse q6dsp_map_channels() to support multichannel PCM formats and use
> > the common PCM channel limit definition.
> >
> > Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
> > Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> > Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
> > ---
> >
> > v5: Rebased onto sound.git/for-next at fcfcd6db32adbd and resolved the
> >     conflict with commit 347e02073b08 ("ASoC: qcom: q6apm-lpass-dais:
> >     Reset the codec DMA channel map in hw_params").
>
> It doesn't apply to next-20261127. You might need another rebasing.

Thanks Shawn, has rebased and send v6.
