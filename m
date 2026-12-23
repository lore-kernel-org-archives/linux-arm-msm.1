Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046776;
	b=i5foUMhGzbg1sG9aaO1CL5Z7TRhrDPxwN4/hTFHw6s8enzdXMH/s4Gtui8I8yLdpUQlD
	 AjpWjcJlNtwz03qGfrrFaduSYtkcO70DTpCYEEP/pQ96wQ6D+upcfBbIyelTf8sdIk08A
	 BlN1EsBp99vXuHy0ehPhzs9MMpR8csqCp/P2j+DjQYYqahP4n+oPltDr5a31i5MAxFMsj
	 S9dlOIVaMf1xnBdAvRJAd4lpSjPit5doibL9ksW70q5qgfmzeEnY+n0uFmChGAUpeVLSl
	 u3h6cc1XSYZwYEB9jooOxuSufi113w8XF60m5MlrU/8aQvL07PihqE2bOFu7vsR2Nlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
	b=RIWJ7NIdowZaTI6uPla+L4lFxstOMTfUG0F9YwuBE+U6FRcdJ9eIomiJ/f450PCm8vB9
	 SUI3I1uvd2yLKiAtwPitQ2UVoVpr2h96qA/PQ/NfcclbbI3cR7wrrDlmIolsleWdalrRf
	 UM4n71sPwP58Aal5I8R0f3jHxNBqO5PSGYBjG3kjUUwy8RlZwu32qHNaxSVX9Fjl/L3td
	 vvoPKbDmhzBV6JzVnhZqEB1rPacyUEce/pLOJnToqzOvgmrsoL+bIiYN9pLKOIlQVk4Zj
	 7IeJVKhBvzPtLlOUPS/10GRhTLYKnOG0zI7X6ba5tphjtS2+vO+7SfH7hxFcZ2zyTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1TQj8jD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsmdAdzT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE55606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE55606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1TQj8jD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsmdAdzT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpOfn511914
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oDeibHHXV/taU+36E3mDOduZ
	ANHvmozwCJx5RdhyWbc=; b=i1TQj8jDH2omGTZm+z0iK+zykImZtCfNdjKvdlHW
	MESDfZpeDfFde1PACwLY99v0/Yr1/dqZmKTES1Up+ccexIa1d9P7dCpJyPxIbsEj
	vORDmmYNvi5bXSq82eJWkJi1VyAXxQewy/ob7nXfHrHXixjuAvpVLxBe8uLIXe8F
	rhxT+p3oPzmXNEClXLGmILjI3KFcfmwpJ5ut2gqimlgb71694qMFGKceuTsgCyNw
	Yc7sLa5WsATbfbOP2jldkkwT8l7XBt5QMjkQz7q8m4j/ZGZQzcKOdXnRBftUqbsl
	WZ2XHVhf6055zQTt8HTLPB1XchQYxotVxVE19fWeqhWz5Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp387u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:26:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75e01so291121585a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046774; x=1798651574; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=RsmdAdzT2rUciaPcwjRUm0PIBoV6ZqbFjPps13AmwJyj4IS3kC2UwNiHNY3wvcXW7N
         iJ4F06zOD2HsY43D6B2qSHO7ufQIxV4KBiyho4FBROEmevTIjTHj5vo/R/65+aNW+8no
         8gUf/R7oEu5iqxglj+g2YSj734mnuB9CtbOpsv11wjqgtueiobZfwLGGE9chB9Cmwvpl
         QUkSdj0sE2or5nUMdfZCdIc7D11cncgaqkMlGT/d+sQtltHmNjILhR7ChiS3rVbRQBge
         DPP0D9HlLNgdQgn1HxyYP/Esntkj6mkWNZ+VH2xqP8xYhY8rb0+0yJucKxm1E2Qm+bjA
         SPvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046774; x=1798651574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=i9BP4vifj/yva+66r3eNwdNJ4oZzWVyNVUdz5AbbrPuAm+YG5tIouQvQ6xV6H6Y6Io
         jYIdlJ6j70FtN+AmUMfUqJOY27kVrJ6x7jyUp33TIBNPnDRCP/nQUCjGYK+Up8A+z1un
         7JdQsmq+jhshR1dch6t3k3AQi8irXcy1PXFn/nCHcx5X2crhoF5soCih3HMFo4V2lC3c
         /2wxiB7JavywCUa4p7JU3BISB/5UWbdRwCGt22oDgLT6Z8j79kNhtnQckfBlr0yCV55m
         nPKH/Csfm1nqCuRwl9rEuCLgpAQVq4gy8fb/6mz6ozYnsswHEximoxBFYeqWlclmXc2L
         uzlA==
X-Forwarded-Encrypted: i=1; AL+hErGRzcpV29SnZJxczClFiwstBYp8IVxJt9PS5z+auEKIF++L3ruDaJPzZqaQUqFKJ+FuaN6zLxzxQzaqx/8l@vger.kernel.org
X-Gm-Message-State: AB4q+uHuaFE+GvqQBXXoKJfc9z9A+u15vxmlFFSi2hVodJ0j1guYbXf7
	sSXH1sBP/fvwmMuvyjJBjv2aRAr7xmGrIX1E/hOYVdimHzOAB5zo3fZaLSE4Z0o+i39noAF1QL8
	oDlFJZlpJ/HWNLKyRmpp7xP0IBPsX+wagJsTOFzNCbgT5zmVr4Y5IH5FnXNCrp0mEUUTF
X-Gm-Gg: AZFdTZdLqjG89xkXCNmpfhVmZbOSJKT+aAGbixyddR6Imexg0WTW2UsJee0tzU5z5ps
	ByAiLAF5PyOCbHnWZeTq6Y/QXSNp0nKGLv0RCRGzD0FqugpDE2F3NXJWu/7G5hn56QzDUj/iybZ
	aoYcSbIJYWUxrsFw0SaHs1U6ZiS9owDzxNYCKoxgAH1vkVA5/X7+xAJk/bFgln2f/45XWaMuydQ
	6vCHHKozOTsil9QH9tV+L5NgfIgPXDduPXnJTj8oxEMp/zLSY88/EStHqr9Sx0ooPqs+M1V1hKf
	64DzV2GcSXvQT4+CUceO068rQihogJl5ABWjGUFcIhvfI/KwOxiE/Jm29xl/Qn0zwpOcaANihWN
	KYbLQcTZ6Zmehf3y8r9FIgZLjbenpd+y4KfN8niBYuOLcQwXVmVtOp3P2hJfRqJ9cjBFjwqQ5Jx
	s=
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128061685a.11.1798046774090;
        Wed, 23 Dec 2026 09:26:14 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128056685a.11.1798046773545;
        Wed, 23 Dec 2026 09:26:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm422246f8f.3.2026.12.23.09.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:26:12 -0800 (PST)
Date: Wed, 23 Dec 2026 18:26:12 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
Message-ID: <aywENLUN3RHplx-V@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="AnQsy1u6z7XE8Yzm"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2c0436 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=TdbIROT6VkbxzaNTYCEA:9 a=CjuIK1q_8ugA:10 a=u95c8BTIuMmpn3_AzfIA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: W8K8Vz-raWTkP0QG4aH3NrwMek04EMYH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXzPDPMFWvFMem
 KuU1I0V/OXq1iQ0rG96Hrft3hT4qOqi+OyMcjq+ELKJe8UlVyKItoGboNaH2XN8tfq/w6gQbBJ8
 vwwK3yxkKsjEfWGKom/FeoNsDVOghpo=
X-Proofpoint-ORIG-GUID: W8K8Vz-raWTkP0QG4aH3NrwMek04EMYH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX+38gnuCpTOd/
 293BRoVQFchNGUQLkpl6X/AQX8ILSALcgqrg+wjqI0Dl2nkYjfs+Y9zk2LgiozLF4zgWH7WOeSV
 pfyGnj9gEk+30akn5TIrtJkRXaTtc3L9B1IC5UbNrJAa6TukxBcUV8vb4ZXs4GM5H1yLod65UpC
 gkcpMAqke0+aLnnQK6/Cb1Xt3QwQWdSwUwBWBKfklNkgC8Yid23PPvKlY50prMkmXhJxlRADMTZ
 N7zpr+gvdmszRRXMVXW3vnqiM/lTaH1e0BqCRHTqFvgJpl8TGZlb92GZrYorHcZtImZ7mOdg6uZ
 1HU5TroDiBUiiYwqyrkjP+Zo9ZxtQf8P0cElB1gIfnfQ87ZO+i6xMGPLjnjKHiImWfOwSgWsTTk
 W20YJMjHgxKZLnzow7bWhTQx+tEmsW2srlHO/LWmab8h4BOBYeT0qHfhbQulkxx4sytlgcssqHw
 rmlL/lHBo/sgQYMqcqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230067

--AnQsy1u6z7XE8Yzm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Replace needs_sgmii_loopback with a match-data callback. Point the two
> existing v4 users at the current SGMII implementation, preserving the
> same SGMII and 2500BASE-X filtering and call order.
>=20
> This lets integrations select a different wrapper register while keeping
> the clock and reset paths free of compatible checks.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----=
------
>  1 file changed, 12 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index a5f0be3dbfd1..8ae1fe3beffd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
>  	u8 dma_addr_width;
>  	const char *link_clk_name;
>  	struct dwmac4_addrs dwmac4_addrs;
> -	bool needs_sgmii_loopback;
> +	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
>  	 * query it.
> @@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, str=
uct clk *clk_tx_i,
>  static void
>  qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
>  {
> -	if (!ethqos->data->needs_sgmii_loopback ||
> -	    (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> -	     ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
> +	if (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> +	    ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII)
>  		return;
> =20
>  	rgmii_updatel(ethqos,
> @@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
>  	.link_clk_name =3D "phyaux",
> -	.needs_sgmii_loopback =3D true,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dma_addr_width =3D 36,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
> @@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
> =20
>  static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data =3D {
>  	.has_emac_ge_3 =3D true,
> -	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
>  	.ptp_clk_rate =3D 230400000,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
>  		.dma_chan_offset =3D 0x1000,
> @@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_devi=
ce *ndev, void *priv,
>  	struct qcom_ethqos *ethqos =3D priv;
>  	int ret =3D 0;
> =20
> -	qcom_ethqos_set_sgmii_loopback(ethqos, false);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, false);
> =20
>  	/* The interface mode is only known once phylink has resolved it and
>  	 * may change at runtime, so keep it in sync for later
> -	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
> +	 * serdes_powerup() and set_sgmii_loopback() calls.
>  	 */
>  	ethqos->phy_mode =3D interface;
> =20
> @@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enable=
d)
>  		 * cycled. The actual configuration will be adjusted once
>  		 * ethqos' fix_mac_speed() method is invoked.
>  		 */
> -		qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +		if (ethqos->data->set_sgmii_loopback)
> +			ethqos->data->set_sgmii_loopback(ethqos, true);
>  		ethqos_set_func_clk_en(ethqos);
>  	} else {
>  		clk_disable_unprepare(ethqos->link_clk);
> @@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethq=
os,
>  		return ret;
> =20
>  	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_100=
0);
> -	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, true);
>  	ethqos_set_func_clk_en(ethqos);
> =20
>  	switch (ethqos->phy_mode) {
>=20
> --=20
> 2.34.1
>=20

--AnQsy1u6z7XE8Yzm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywENAAKCRA6cBh0uS2t
rM6sAP4uL2G09vHSS5tZXsDcNqgld4ITvZRAPT7ddbDUJ6WlhQD7BAN6tdz7Y6lG
k4fzXXqqX+YICFcozikbPL0egtcIlAM=
=NV2M
-----END PGP SIGNATURE-----

--AnQsy1u6z7XE8Yzm--
