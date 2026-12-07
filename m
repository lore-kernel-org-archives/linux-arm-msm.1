Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676619;
	b=gxqPHqJNLyGy0A8mpjfiIgoqNylxIzl06qZP2SbNL908sBR2AVOzoB31UVlt9kA17VEH
	 5qA3HNhuVIVGRN8zn1vzCsROwlt0rHsHzyEePRJeDdpHO3yU86z3uOejhkY36xurxHKCu
	 SObopTU7cuV4u1j7FBJ8l3vezbqXtEpkDO33V0F052q8yV4RG+qXLna/+6KzN1A4lCJ0n
	 MgQboAKbEPx4tS8RNX1dGw9UTZZmE8C6qksWUX2IleH5T58RUopO8XgZ7MrT9vBlUR8ef
	 WmzMwz6rZmPenVMxvD5688oiSn6PvqM8OqG8EGdblFGGcmc+K8HELiGXw5/Kh5rkjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
	b=JdWHSPn/B7GWHr/lSI1qo/kU44L+ENz0GMofK+kyRtiF7c+NyqC7NKBfEloh2QZFKwbD
	 P0Wdri6kPnbz9OzxW/H4/oV9/hQ0nVQ7htJXG819zePHnoyJqleJJbWLzL2Pev6KTEEDC
	 3i5qR46UxNQzMPnFYsKs2wLrZi1IRu0fUFX++33JEfRjzU2N9lPawZu0LqGNZLbcW1QA8
	 KlY/f28RJltdqSXOv0Zcz+eO14ZTCPun02eFWEdUPwklALr50fRmGO7Lvz/BmJMiwr1MO
	 LH/uGVCf+9ZUbHk2wuFR7NKQB86zZubyBRDbJ76KjICGjMITIig0IU6XftTRSUFU86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bj0rxm91;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8D2606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 20:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8D2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bj0rxm91
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVdvZ2741772
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 20:50:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=i5BsNHWQKd4qxCM3tuZupsRr
	fun+0dMyjRJSlt3ocwc=; b=IOuALWquEQJrQxhNCF/hmp/XaUFWojksAquPb4nH
	N1g4ztmzTzxsSlb+V+A+FDCbqk0avi+70O103KqwOxV9GF9bBG8bqo4ssTJZIxxf
	TV0WB1yR45m78fQaqa1I971+HlNMOWKiLnZAKNxPbR3am7wHOx01wnRLRGoIkVRL
	OfCDA7kjrcEg1zWFFS/ZUz8ILOkrzfUALrB8fUTKz068CJ9GQr0LVsjc2v2YxeSs
	5MbRleHDi0397+EFdgok7iF6r3p3VqZs5qISXx0Zs+8E9gZAvCjfbvc0wO259wxk
	JhL88ZwHm33yDH/loHHeWHJhUK9FTFY9EjoPx5dU0gKgWQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsjqmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:50:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so540843085a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676613; x=1797281413; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=bj0rxm910xiC9SQDbefTeA87mHmQrfGvhtq9CHM4hz+P75RQ1GeiIl9zumIUV6WwuF
         x8wUpylUbo5feau6r9WgU4E98t0Vcy+Ba8YUfNZHd4NQXCqaiB7seWrEit/aGRhS88ba
         11pO9jG9NrJccvKSgMV69cpoekHn95q3IR4uwae3DhKRKoH5VB+O7Ltf2Ms1LJUYAEfu
         kSAbqKFhXJ93AgyfP/GOQ/SEOtmUVGN1yYxyNsDUnhLXcfoO9uGEPd+njDaX1EJ3IOCf
         TY3Hs1X9q9iO2PRd79s6T9hT7MdONJssGqa8tKctYk28r2gAgYqKR6mli8G2wCZ5Y5EI
         naNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676613; x=1797281413;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=gOOwVpMUk2yqJtH0lB2qo/TuwkjuRHTjxj6/d5F+yK3JtSvXf9mchu1fbAT+yxNBWt
         fbutk22qDRRd+t6XBedo18mr6Z8ZaEPhPRXs9q6LykTKapQMS8TV3be02Fo5jOYysCje
         hHRGrQmBSd8/LYnfAIL/a+23t2N63cnmw95Ac1kQKOae35jyOrl1l/QKqO+Ilf7KbVYo
         r+Iw0oKfV0zDxv3wv86d0K683ZFVUVODVNKD02gCFkrJySXnVbRHVNCElFK4MXXUsDUN
         waNIZZonEYz5YdJ9yYLHL6fq3/HwMt6UZ6wyT1hcZ+4g4gkgRS2IcaBiU54Mj7u1lswX
         vOfw==
X-Forwarded-Encrypted: i=1; AL+hErEWOlpdl4I6gL7w8NN9uhyUTDZWZPhD/dWWB0HJtFB0d03RTgVpUwAQtY2UEp0lPMytc9fKqloQR/oo4yf/@vger.kernel.org
X-Gm-Message-State: APuU4Z8zjvBRp7ue36toZZ2cFciV+v+tKcTRXQ6pzv/m8+LLrtwW27nB
	WhEfZfPxf4LmQph2sHGPifusZ6VUcrn1zN06CBE46giNVMyg0YBmLVQTeEcNqR99/lvu/yvLQ4X
	IElv7Iwbq3Po7odgwBXImk4zQZB0S8rpQFUHKzp8ttclYWuZlduk7sA+2A9Y7wM+vL4gE
X-Gm-Gg: AZFdTZfv0enVqMNjryNDN87ozXD1C5KXuyOFldj9XrejzI8Ezm5+6niMIcFdLHb4Eco
	WitfX4JdE25IKDGhx7HhdiwUcP4ojoTs1jHPn1K2lv38bWSn9wlt+Q/xwmoSLXN6wbg80NN1Eg2
	qZkhwYIaPSiyWfBeMou3o6GozJOcCO1KTkv0K2U0AHh4hn9TcvqjmdgjFj5FqPrpkbUoQ8yTcsL
	9hL+w6VzRltu8rOi09CI6pdLe2XrFAqsitZeJaUP64Ow60t8o/14v5WB8Osy9WokOgGc3JwbFRD
	yqO+g4T7vwt2lIeFmm4NM30EWLFC1E3PKXzQSu0c0tP3UU2iOzloFMe30+ODCliPNBvNl+KjPuT
	Dix+oejxi8ZP7RIFexXGogQISuISu8eUO8/HN0qvRcsgfB+gtH+/0XrkZMVTP
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530298385a.58.1796676612997;
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530293585a.58.1796676612371;
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f52187esm1009251585a.41.2026.12.07.12.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Date: Tue, 8 Dec 2026 02:20:02 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <axcb+QdZaybgs5BP@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX4//Lsd2WAtss
 KvqeydFGVcO5sV7CqxjDccghf0TPjbhlo/fjMKwHGt2iBcFZOb9rHAZfJckyLiAcwW393LjVLER
 zWAewwUCEUYd0zXK+FlwKbqsm40y8gs=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b171c09 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=erMLwNnyjgJoOvcj8G8A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: xNzcl6ENppGKv74ebGJ2tK1h8yYlIyUZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX51Sb+K0fEnMQ
 mOOQZw3q0zOY3kpI/zuj58t7f4FkNqfCINaMgWr56Qk0cLggX0MzETm2Rkw52nzyy2d58HVegev
 8nhjlStVuzjHZP8ZT7WD6DcPUxqX96KCOnhCOtYFhj8XeHnilAY+pIfJFOCGmE5T6Yq30KrcEKp
 mDz30pYKNNRvquAOBNXC+EWNHhWM5DZp1QVUUcYeaZvlsfOBUEhpTmJXTcxJvrb6pyAJQgDcA6b
 MV3wyxX3BlUBUo+SS3Kr5S4gIuTokZs7GRm0ueBMP109qjOm0q/DoHXNrjftLuDZp7LJvqZoiH7
 HJUA4cbcjO6CyXyzOF+qXTIkQVDorwDGkQze0eB9mxw4pSBmMc0N7jo4KEc58qI4QEw6d7YHggq
 KUyoQLgSA+u9QmYaMdHPJcD0Mxusy0qStM4HLrwmxQV+LF7DSfiIpgV2mjD5KzJiXddEox0HEQg
 g+fK1jWRcqZcgHw90Tw==
X-Proofpoint-GUID: xNzcl6ENppGKv74ebGJ2tK1h8yYlIyUZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070072

On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Can this also be reproduced by a rapid administrative down/up of the
interface, or is something specific to the safety error required?

> 
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.

ethqos_fix_mac_speed() used to disable loopback, it's now done by
ethqos_mac_finish_serdes() which is called by phylink before
stmmac_mac_link_up/fix_mac_speed.

Was this seen on the current net or net-next tree?

The netdev bot already asked, but please share the tested kernel tree,
device and steps to reproduce.

> <...>
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
>  {
>  	struct qcom_ethqos *ethqos = priv;
> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
> +		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
>  

Doing a DMA reset from the glue driver feels a bit hacky. I would like
to get inputs from Maxime and other STMMAC reviewers. From what I
understand, the fix_soc_reset hook is used by dwmac-loongson and
dwmac-imx as they have specific delay/reprogramming requirements, which
is not necessarily the case here.

If the missing RX clock is specifically caused by a power cycle of the
SerDes, could we just re-enable the loopback in
qcom_ethqos_serdes_powerup()? That should remove the need to override
DMA reset.

	Ayaan

