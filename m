Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971856;
	b=JpCz1zvgNaRChya5Tcannl9tozB9PJ4rTFZVUyjB8En3ayMMmxEk2XiDHhPcHf2zRyYe
	 XiM+AJ8k88iPga79u8x5mwN5CbylyYa1uHexA0cNpUwXFGM4pS8nnISVpJwEkS2RtXcLR
	 R+ETAGFX5euyad9atQ7sWFQjS+S8b6jmFdXDwy1Max+nM/Vr/ffBOwuxRLQadGLiFJEqK
	 QDS8XdKP4dNcImmHfIz7PZ6OA6AY6IC/VMzUrTYcMqMMBppxf+XHCoJjN4MImzuBVKT0M
	 Av8YW0QPXou+VSIZhe2HyaDwxbWNVXgnTk5r72ya+jRhOOhd84yqLC8613DhicNseUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
	b=zYRACq1MQ+DKw7Jd4y3tOj6jxprNF9YrSGFTq8QGjp8Zu6et9FjM618VOv/ysr+/puh8
	 iaB3sAjf8v8uvbBOjY1CiM5V2npszQc7TuL1Sj6/KES2iroZT1KrudcbdXQfvZdYCNjcn
	 wDbZ9Uoj8JHYj18e47ZQbztyrRuYomxPAD6X12289+BOGl6HY4g7MeXX6a2QOXqGbnOaV
	 O3CH1GnGDg5eCWil0sk7hIUtLR7+f+hHGHsoMBfxb+UpetTZR/mXQ8xPWdir/p9RgbEnr
	 tjiFttZyENppI9JsHLkn36ZdF4yxfLHyWW90uXbHFhc5griUg2sZhoJiRuAn202AB1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyAiVpte;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iIjPuvkL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D17F606A681
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D17F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyAiVpte;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iIjPuvkL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u58C2870963
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:50:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=; b=WyAiVpte4byzdV/Z
	XvyJ6xZxKnD7aYbvTCBxYvs4SG5fyd1e7WMQ8Q+PRIV20Bc0ngD7JA9VKNz/sc/L
	7URcWYE2zkyeQ3R0lumEXprxV5eEy1h1GLq3PYvKZnTuPZhiic/yJhO8RQUIRYQ5
	wEvalkqxmpPosdhLQ8Peey1dyvzsXw0YB4XGvdyOblhDb3Jh9AcfcSrBTsPWALfg
	UK7Bh/3s2Q5ZvTCOCLQ1H4LouTBKVOkn2oD26oP1lX+GLZooFjt05zE3i8Edz2cN
	GIAIurvoh+vsQ6/Vq3+LRlFOrCTOXaNixfie5JktnZJs3A0doE0UFmhbzUJ2Rw4a
	kEyyig==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9aua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:50:55 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-68039e1fcceso543389d50.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:50:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796971854; cv=none;
        d=google.com; s=arc-20260327;
        b=QMXNwgkjuptwx13JshcUH/D41QIkns5ydsiDXzTbrx21ESoe8vDqLicinSKrYrfaq4
         SQTGqruLN5LbP8XKQYxB3NhMT6lyXcVocQ81ob33oJm19aIGrFbhsW+OcPuuySCJU4D+
         6cKlIg0xlpokbpk2O/uI1QwNqoByJjuT9l+rZrv19AR+Z3wzRxnlKR+4kgBSC9c5RiCr
         U9JDh5HuSaBeyJ6fnvUXPDzMLLl2ETaVhgJGHwe4RCXb8TJQ/Uv2wtJHc/KFVLIfQKem
         AqQuv6T+kyQ7cFDbGCaARBIpqHv75iBaSFiVUTqpAZ4MQvLWnDVeAEX0DjbNCI9YEw54
         3/VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
        fh=nWBFfSEZyBcCHnyW7Eek5BXY85KnFdV9jNqxRawsD88=;
        b=q4T98UyP03eD8W6SLtHhEnkcv7QCGBdrp92qOcYL5kS/hHL4KuMCjqFPKslP8IHav0
         dPHeVh1DxxjFIJJGXXrod5xYAVRzPlDms1gq2bUdydLDIKUtVa+OEziJYrtRjeae8D88
         uW4nASctW4r59JjgXuNg4s5WHJWlJDSmPODZWKfjPTyFhJKKnLwd+GP0uPPzmiTZBffv
         Do79DNc2WkFjUn+XrIi/xM14IaqaKoPI1VeQ1GyYKTP9300aDk9Aamb2F32/WAzVOQeR
         MgGU/Jiy2SMypyz9A+CQj5EILvHucC0klI3nlz0GP2vzm4RFu1WElQTV7fL4y5YNSQBf
         LfzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796971854; x=1797576654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
        b=iIjPuvkL/CO3bTMvaa9xmsSJOgdOTcmiPn/2+wxsR/AyP9BrkADHumxyCUXUt6P7up
         KUmxSHZBSEJbqvEl9ee+bTJeda8MEfbxBjWf/zQ5ZgjkbX8ZYsos9mt8qJq2RVxwZwnX
         +cLADr3C+hBDe2ClaDqiLysqgX//sNMnCsTzMz7TgxzYeshPOyTDWyBJmJjgE6q7PMGh
         avW6qOD2PD99SE9fndcwWWrdDyloirfnVYQNNAMhNoFae60fJp1IiSxFTPBIHRHSbauQ
         rAt3oS2W7S0xBbSWM1EtWODNkvZQP+dQQLW1m6WYEj8CPF0YUS5uTuCuzc8vhFWqYmYD
         3XLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971854; x=1797576654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wi4kXdOa9bHAPuXefuO7LtzGV7sjdQkSoMFqKEYMf+A=;
        b=L8aAEwmr4kePVKeHXykYvS41bdXi2cPrGfjrT0dYMoJdx4VoFQGJvy2/MGQ4XHIJ/N
         YR32U6sZowRvcMYSnSD79/fpq5dM8ofab00+6wIAOPZ25OTAomcHcTlMF0/cHjGAf2vd
         7VP+RHhcqEo5jyMABYYdCsjtxdhu7B2nkT2XeHlf8biu5M1LWu4VwxnpWIfAx72oMBe9
         oU/nvnrOAhKq/sn+8/POYUuJjd/9roJCmpT0JeSlrJAwUixM8CpFb/RxHEkVG4OmXwA6
         hegeLgFyVoqqq8yhDl0i1NXwa/Q2umaQ0vGPZgRWs6mfcJd8fPhI0NihstWVHL2zV4ch
         PrOg==
X-Forwarded-Encrypted: i=1; AL+hErHDbgZPicfPwP0mJDSwAVzAjke2bUxrcbHSALUM6vMYX2tT47PWFfrL3WmqiHSymwrfLbKR0SRYJecrpa8C@vger.kernel.org
X-Gm-Message-State: APuU4Z/r6MKN2TyTzvWdTki31CdCsdtyO4z2zmTxaMeocIgKcx7unw4+
	s+1IgpYR7rjvoeCVXCB8Eu1m4HtouZHlGYrUDnA7ZNoXA+p335p8V59Mjb7o+CR/jlmEI8nJq9X
	GMqrumryM4ucG4ae/FlP4nc0qYSgL6yxIDC9lb6bvHu+tU4tqeYlQl9JUo8IO6GqerdKYwRmne6
	lyGbFjU0JvWMhJBk+QjWMMM4+Cqfu4oyiMeOVyjmaEoEI=
X-Gm-Gg: AZFdTZewfrIy+dcXziQSv6glNXM1O00a+3wg3izCwZSD0/kqIjeeuxM3ZLb75l0aVOC
	bGhRB8qJWXpQJfqZ5vAkZw/cDf1Ehm6smNrvPRmv3mEDu8q6+EttuLnp7ENQkhMqXb0tjXUjqV6
	gBkiAxFLToR4y327QUtbc5cxWi2LkMXZSyIPWUKgiyAaIkdMyhWwz4goeqmQ==
X-Received: by 2002:a05:690e:1407:b0:67a:5135:14a5 with SMTP id 956f58d0204a3-68054f30e74mr466650d50.46.1796971854043;
        Thu, 10 Dec 2026 22:50:54 -0800 (PST)
X-Received: by 2002:a05:690e:1407:b0:67a:5135:14a5 with SMTP id
 956f58d0204a3-68054f30e74mr466623d50.46.1796971853536; Thu, 10 Dec 2026
 22:50:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <179695879595.3148.13010877189617951108@kernel.org>
In-Reply-To: <179695879595.3148.13010877189617951108@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:50:42 +0800
X-Gm-Features: Aa3M54oOsnePgzieHMb9GKIwSU153kohw7fLYrU1UbpW0VzuK3HEuKunNPfn45A
Message-ID: <CAPTcHHRQ7bpKP0svLvES=JN5VstO_bcRWg_RZgUxE97dTBCUjg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, quic_jsuraj@quicinc.com,
        fancer.lancer@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
        rostedt@goodmis.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: q3htA_IZfzJy2DjizMaOgJzqdscemrl2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfXz2lHZkweYGxr
 APAVMwf4LDZzk3fnAKXkFNVl9dyIkJedYblTAE3C/DIBKsAxslBNbF6d5eNIL+1JfhijTpraQUv
 wOjo4IzYNx7JeW6eqXFumwn8Iv6SaK/QUFYPspMfPwkrsooJBOtUsBytmOQ2kAli7BiuEplhV1J
 bknTsDg8iOp/Ez//Mp0YqwOqKr8LpwZzuMc/99uYIkDWm+jXAE57XVEFvwg2Q/sJhGS9xpUJy1l
 Jr3dVR6oYdfWAV62NLSAz9RkUed0Tp+aSEx1Ds2S1wf5RgAZmDbhXOM9XpsW+ZSs/8+2lTllgqG
 /+R9ic/NI84odKhzmY1VC41yby4FMhTdO5sixm6bPHptH0y7PgjJM3guB0b9JP7nVcpXmf2AtVQ
 Yb1rZjpTb7qBDlL/VVKsc9u4n2yRxMQmTeXgVKsXKsBS0Nnxs1qsRL/OxKp3giqpl7Hm40+yR3C
 eSuPS0H3CRbzHTNFIjQ==
X-Proofpoint-GUID: q3htA_IZfzJy2DjizMaOgJzqdscemrl2
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b9d4f cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=jpLsrJbN08Jw4uL9suEA:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfXzhvyO7z6aR3G
 jY4e4EeWPX6xtXER/WyAk5TvPluFIfTbVmQko/UPGkBD7g7WhADXMVfKXa0+8/vrCzMWto8WLIR
 gTK8a6Zrg58zv4h8QmZlFnyjS898mZQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110027

On Fri, Dec 11, 2026 at 11:13=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message says the SGMII TX-to-RX loopback enabled by
>   the new qcom_ethqos_dma_reset() hook "is cleared by=E2=80=A6
> - [Low] The Fixes: tag points at 5c2215167d12 ("net: stmmac: Add driver
>   support for common safety IRQ", 2024-02-09).
> - [Low] The commit message blames the DMA reset hang on the external PHY
>   not regaining CDR lock after serdes_powerup().
> - [Low] In qcom_ethqos_probe(), the new hook is registered under `if
>   (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)`.
> - [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
>   qcom_ethqos_dma_reset()
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This patch adds a fix_soc_reset hook to dwmac-qcom-ethqos. The hook turns=
 on
> SGMII TX-to-RX loopback and FUNC_CLK_EN before the GMAC4 DMA soft reset.
> The goal is to fix a DMA reset timeout that happens when
> stmmac_reset_subtask() runs dev_close()/dev_open() after a functional saf=
ety
> error.
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> [Severity: Low]
> The driver already turns on SGMII loopback and FUNC_CLK_EN before a DMA
> reset, in ethqos_clks_config():
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_clks_confi=
g() {
>     ...
>                 qcom_ethqos_set_sgmii_loopback(ethqos, true);
>                 ethqos_set_func_clk_en(ethqos);
>     ...
> }
>
> That code runs at probe time and on every runtime-PM resume. Could the
> commit message explain why it does not cover this path?
>
> The likely reason is that it never runs on this path:
>
> stmmac_reset_subtask()
>     dev_close()
>         stmmac_release()
>             pm_runtime_put()               <- async, no autosuspend
>     dev_open()
>         stmmac_open()
>             pm_runtime_resume_and_get()
>
> The device may never really runtime-suspend between the two calls. In tha=
t
> case clks_config(true) is skipped. The loopback that
> ethqos_mac_finish_serdes() cleared at the previous open is then not turne=
d
> back on before stmmac_reset().
>
> The clks_config comment in qcom_ethqos_probe() already notes that this
> depends on "whether the device has already gone through one real
> suspend/resume cycle".
>
> The message also presents this as a TXUES safety error problem. However,
> stmmac_reset_subtask() runs the same dev_close()/dev_open() sequence for =
TX
> watchdog timeouts and DMA TX hard errors.
>
> Would it be worth mentioning those triggers too? It might also help to sa=
y
> that the new hook makes the loopback enable in ethqos_clks_config() partl=
y
> redundant.
>
Yes, this is true.  the new hook makes the loopback enable in
ethqos_clks_config() redundant in probe sequence.

> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> [Severity: Low]
> Is this description accurate for this tree? There is no function called
> ethqos_fix_mac_speed(). Neither ethqos_fix_mac_speed_rgmii() nor
> ethqos_fix_mac_speed_sgmii() touches the loopback bit.
>
> The only place that clears loopback is ethqos_mac_finish_serdes():
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_mac_finish=
_serdes() {
>     ...
>         qcom_ethqos_set_sgmii_loopback(ethqos, false);
>     ...
> }
>
> phylink reaches that function through stmmac_mac_finish() during a major
> config (phylink_start() or phylink_resume()), not on every link-up.
>
> Commit 834c72ca306cf4 ("net: stmmac: qcom-ethqos: move loopback disable t=
o
> .mac_finish()") moved the clear out of fix_mac_speed. Its changelog says =
it
> moves "the qcom_ethqos_set_sgmii_loopback() call which disables loopback
> from ethqos_fix_mac_speed() into ethqos' SerDes specific .mac_finish()
> method".
>
> Could the message be updated to name the callback that actually undoes th=
e
> loopback?
>
This is already fixed in version 2.

> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
>
> [Severity: Low]
> Is this the right commit for the Fixes: tag? 5c2215167d12 only added
> handling for a common safety IRQ line. It also predates the helper this f=
ix
> depends on: qcom_ethqos_set_sgmii_loopback() was added later, in
> 3c466d6537b99f.
>
> Stable trees that have 5c2215167d12 but not 3c466d6537b99f would pick up =
a
> patch that does not build.
>
> The hang is also not specific to the safety IRQ. Each of these callers
> reaches the same stmmac_reset_subtask() close/open sequence through
> stmmac_global_err():
>
> stmmac_tx_timeout()
> stmmac_dma_err_interrupt()        (DMA TX hard error)
> stmmac_safety_feat_interrupt()
>
> Would 3c466d6537b99f, or 834c72ca306cf4 which moved the loopback clear in=
to
> mac_finish, be a better match for the origin?
>
This is already updated in version 2.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..e1c8451d5371d 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
>
> [ ... ]
>
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
>
> [Severity: Low]
> Can this condition ever be false? Earlier in qcom_ethqos_probe(), core_ty=
pe
> is set unconditionally:
>
>         plat_dat->core_type =3D DWMAC_CORE_GMAC4;
>
> So qcom_ethqos_dma_reset() gets installed for every ethqos variant.
>
This is already fixed in version 2.

> The comment above qcom_ethqos_dma_reset() says that "QCOM GMAC4 DMA soft
> reset requires an internal clock reference (SGMII TX-to-RX loopback)".
> However, qcom_ethqos_set_sgmii_loopback() returns early unless both of th=
ese
> hold:
>
> - needs_sgmii_loopback is set, which is true only for emac_v4_0_0_data an=
d
>   emac_v4_0_0_scmi_data.
> - phy_mode is SGMII or 2500BASEX.
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> On emac_v2_1_0, emac_v2_3_0 and emac_v3_0_0, and on any RGMII setup, the
> hook provides no loopback clock reference. It only adds a FUNC_CLK_EN wri=
te
> before the normal dma->reset.
>
> Should the guard be dropped, or changed to check the condition that
> actually matters? Should the comment also be narrowed to the v4
> SGMII/2500BASEX case?
>
The guard is needed, but the comment can be updated.
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>
> [ ... ]
>
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
>
> [Severity: Low]
> This open-codes the DMA reset dispatch rather than using the existing
> hwif helper. stmmac_reset() in hwif.c already does the same thing
> through the callback macro once fix_soc_reset is absent:
>
>         return stmmac_do_callback(priv, dma, reset, ioaddr);
>
> stmmac_do_callback() checks both priv->hw->dma and
> priv->hw->dma->reset and returns -EINVAL if either is missing. The
> version here only checks the reset op, and dereferences priv->hw->dma
> unconditionally.
>
> That is not a runtime problem today, because priv->hw->dma is set up
> for GMAC4 before stmmac_reset() is reached. But as far as I can see,
> this would be the only place in the stmmac directory that reaches into
> priv->hw->dma directly instead of going through the hwif wrappers.
>
> Could the last four lines simply become:
>
>         return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
>
> hwif.h is already pulled in via stmmac.h. That keeps the glue code on
> the same abstraction as stmmac_reset() and drops the duplicated
> -EINVAL fallback.
>
This is already updated in version 2.

Best Regards,
Hongmei Xu
