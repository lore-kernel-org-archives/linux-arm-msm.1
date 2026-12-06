Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558834;
	b=bOevzVOSSYPag9MQZrO9qOff00yLTPli6rey8xAaBbVDUU1JnhVMNf4uhn1tuxsxrM4B
	 LWi+tbKS/VvA9acqnw5gCKzLeFDEKCdCIEkAvJOF4uA/juoRaa00GepYOu0lvZCnaIWu2
	 /0n2Yjrk4KLITGiUwewKPdIYJQlsmYGh2lQKTMkfK6kPP6uojq52MDC49LzmWShit6FlY
	 FGVBKQLLzNywTCdvOfHrJrxKco4WCPlIn+l5OAsHEejd0+VMO3WHBnHkqJA70JVAV9BH/
	 BLuevSq8xMSBxM3g4WfEzup9VnYOHY4hXWsp1INPsk4cOT545LVcu05DimJ2vWAZzBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LimEewxLzl/6VMu9Lhd3Ml2frclGIkvCB5zsvZGbnR4=;
	b=Xo4IrNKrNHK4lo5gt+3ftMF6erVahQwGc2PWBaidXYEJzy/BKCNbY6R0h0Kbr7o+tLJD
	 sAIja5nZndpz+eeswX2FGFA13y++o5Pu2IvIF4XjH+D3TjHsYOvnxuaJwoTGc4py9NBg9
	 qW3+2csetQi1WgANJVyF/qKQ4v6UqQDmvzRoxf5tlAZmzrtkdWa6q7Ml+I3IIldRUANar
	 i/mdyvNi3cKJzWtISneB+T5nwxQ3fTXlMvC2yoYDBxdRHBP6uDDy8FuJkecdTNowrwZHo
	 PSK0NdqXg+NPlL0Fw8FnAFEPCMV8iUW0LmzTC6oEz7vHY7axeZPr+Gngqf91o4arS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qj4Te35W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6OoIwGn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93868606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 12:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93868606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qj4Te35W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6OoIwGn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALpZ6348199
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 12:07:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LimEewxLzl/6VMu9Lhd3Ml2f
	rclGIkvCB5zsvZGbnR4=; b=Qj4Te35WD4Y+l3HbsbkYJs+yHNRrzLVZo6PkekHR
	MwT55CaBwVQKGSnlrtv+1i6gHAUQ/R9OzQnZoCAcMfRSwWGpXwobWq/vTNdKuapI
	wQK4GebIi36voq337H9BWgKo6ZWfaJ7/x23MLvOgj79ANBJ40XfPC2us0OeDztGD
	8DcGnzMHKpbQ3qu+ftyFQHthk87q+h++P1R+7pWUeJOZAV4ozPakeLDCukHQZ65x
	sfQUaPyo+lYN3O/dvt5haVAnY5KMDzMV2THdTwi9JpFR6loacQH5jNW/woe5FclU
	LccBNhNQZcJD5Ke/acTSSEqSRzD2eFsLgAMSZYczPW/QiA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3gbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 12:07:12 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a9009so40878066d6.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 04:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558832; x=1797163632; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LimEewxLzl/6VMu9Lhd3Ml2frclGIkvCB5zsvZGbnR4=;
        b=A6OoIwGnYZn0PduHcpDxv1CCMxGV/M5QJCn84FgGbDqh1bL/HPhUjbTCHWPOFm7ZGD
         V7NhKI80kfva+nrjASBEag0NJs7fifl4NkVI2qxcVmP4QU31ZeTcBzAq3uv+lh004FH0
         UcV/6KwrrxDNFWtrDRv5C2ml5SnazvDdNgodg6OyFKEIAgwawtHaEFVjj3XG44sAJ+jf
         1E3RZ33TBjirNvRFyN5Itmi/UqeJc8vYhu34fWoZfaN/z+fQFsLZRurFCtET+Ou2uReS
         uIVvkSoye4ioFxKI3nr3Q1YbiAk6zWHDatBuu/ckACN5WyC9WBCpGWotVhWajoZdxqSn
         RvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558832; x=1797163632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LimEewxLzl/6VMu9Lhd3Ml2frclGIkvCB5zsvZGbnR4=;
        b=DNpVWfeChhAnR4nlcO98cTaZh8JnX7z0GGc81uLzr2e3xN1bGBEQWAPSfQ/SjvUNVC
         i/RYx7H/YdJnuxNtjm0wdXlF81k0nq3ugilhXlVL/Utvp+StA3k3ObuQefXfRdWZD5wb
         sJMmfAqer+wIGbp1B2UlDuXEPmi0XqXfcM7KJ3R/46JhNpH7+zHlGEktGkNEtCxGC7aB
         PZvI1eW1AJVjiNNodvMJR1UDMk6O8xBNUfuLKmgNg+tkf6fxsBhLBID9cwJNxS6iSyWS
         3zYWQ1nsVzfZy5bl4aEsoRcMAV9U/5i68+spqHdrNWFrgWTmlT7uAWpunOU+4Sxbk+tV
         mgIg==
X-Forwarded-Encrypted: i=1; AL+hErE0zsQ2e6GcuFxXEMqZnryrvXrL3809eOHcyEnX5qD9OVI3QqLXrgmf8cIA7/IaTHKzTjCsrmFqPNC5OphV@vger.kernel.org
X-Gm-Message-State: APuU4Z8l7mSiHC/LJkjbOE5K+OChZgnaP3ycSYY0p7D6kVfxCUO1JXC0
	G9gntJeNRjpmuzjOYyZfjHzr6BLrMEKtOCSNdh6eGyGGGlB7iQvisT4C+kBLBlbEjnayuToe54d
	ml5Zro8J+XamAmH3xlEkq1cRHzt3mDDvjL9ehfF7PNggRJW6QnifFwt1qPNpnOJyZldkW
X-Gm-Gg: AZFdTZdwBOyW2mlcf8HGGxnvbeIy3mW7nS3kWEVWNUwDxpOXcbTIwgh/SUQbNXTFJhO
	XfzpKzTIUFc0tpnO5M1qVPjGlZbTkzcB4vTCfl6NCEslCC2KqdV/smx3f5GkGdRXoyt3X1y1MRw
	qguoyzP7Ne7eKIB+LbM+HAetPX+4dzoDX9ANVem9mivX6ox1z0O3/Be62sYPSIf/35I7AYv+Bt6
	rOq0rgpTTWAdzjUYoA3p8l178c7hljsRc2Awij75Rarv8a70jZaYT0/MEMNz79+v6Nl3eNRwO3J
	HbRH+zyBq0dpsJ2Cia+t2xynw+jUdFWdu91xiUlaomBJJaB5CCYuAGnJ3Hqc10Hgg5KaFDsRbaG
	cxju3CohIiMu4RdM43tt4a6oYaiBUJ+mT2RMvt/l/hFZXBsHxM8QSE++jQO1Xew==
X-Received: by 2002:a05:620a:1a10:b0:949:3ec9:9d6 with SMTP id af79cd13be357-94a82dd93cbmr1174866585a.43.1796558831444;
        Sun, 06 Dec 2026 04:07:11 -0800 (PST)
X-Received: by 2002:a05:620a:1a10:b0:949:3ec9:9d6 with SMTP id af79cd13be357-94a82dd93cbmr1174862985a.43.1796558830902;
        Sun, 06 Dec 2026 04:07:10 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm92762015e9.0.2026.12.06.04.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:07:09 -0800 (PST)
Date: Sun, 6 Dec 2026 13:07:09 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
Message-ID: <axVP7a_l0kHA3ASk@lore-desk>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <ab898725-46fb-4793-82b5-8a9aba269910@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="MdfTR0cQXIqb+ULr"
Content-Disposition: inline
In-Reply-To: <ab898725-46fb-4793-82b5-8a9aba269910@bootlin.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX3HivqSiZbbzo
 iWWeHxqWPg9NdnyO21DM9AWLlintkHF2iZN+YZmUWnMvgA/4HaYQ1wGATH7UJ8k3t9PpdEctU9+
 HQ6Ilu8b63+M0RdAqqese8Gw1fgBRDs=
X-Proofpoint-ORIG-GUID: tijF_wl74d2kntK_QRVgcOhd52dXBejF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX/U53MtIhRPLL
 i0OOVYVxB80u2Ql7QVjabePtr90e2un9FYk2OVxUK+2a94WUcPEadhvRqGeqsRiKg3k1oT2TiME
 zeRI5FlXaOjBvYwZcc78Xy2A9xn7KKWV5H2gGB+jAqHY5tbt/bLzjP3yz8O5+5dqEL7iLZiOwkF
 EBsQ30iKRkrEgeWKmvXDI3Nx2noabfn3tJsPr3h6XPV6HR3PFlNNH3o2CcVpdB3Rf7Mta+n0WLX
 j29xXyryK4GwjESjUzAzYGYfpDIgjisxeZLz8CKJFwQPK2bpOhsZQseep80KIzHQiD0/U3pt+xd
 /r6kGOE6V1wESNG8UhlSQBhdImDcWwSr3GBW1i09UvvX9vxKvI59kWoh5zqGTt9jZokd5Zs18JJ
 Wn9hs527xg9aDBY/Xff8LC4Ub2GOkTSIWj/MKitrmDbaX9MsLCcH/V6Shog70WBfenwntu9NhUh
 I0Y0SqziSRPauq7XMBg==
X-Proofpoint-GUID: tijF_wl74d2kntK_QRVgcOhd52dXBejF
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b154ff0 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=NEAV23lmAAAA:8
 a=WZhvhkGb_tGRX5Gvt2EA:9 a=CjuIK1q_8ugA:10 a=WjxvRvYk3ZeoD6JKwfkA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

--MdfTR0cQXIqb+ULr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi,
>=20
> On 12/5/26 18:31, Lorenzo Bianconi wrote:
> > stmmac_phylink_setup() allows the PHY to stop the RX clock in LPI
> > whenever the platform does not need RXC in LPI and no VLAN features are
> > advertised. The VLAN feature check was only a proxy for "the driver may
> > program RXC-dependent registers from atomic context":
> > stmmac_set_rx_mode() and the VLAN filter callbacks run with bottom
> > halves disabled and cannot use phylink_rx_clk_stop_block().
> >=20
> > That proxy is fragile because it changes with the advertised offload
> > set, and it does not cover CONFIG_VLAN_8021Q=3Dn. A filter update while=
 the
> > link is in LPI with RXC stopped can be lost, leaving the hardware filter
> > out of sync with the software address lists.
> >=20
> > Since the driver cannot know whether a filter update will happen while
> > RXC is stopped, keep RXC running and never let the PHY stop it during
> > LPI. A platform that has verified its filter programming does not need
> > RXC can restore the power saving in a follow-up with an explicit opt-in.
> >=20
> > STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is now redundant, so remove it and its
> > qcs404 setting; keeping RXC running everywhere supersedes it.
>=20
> That would introduce some power consumption impacts though no ?

Yes, you are right. I guess this is a trade-off between correctness and
simplicity of the fix.
If we disable CONFIG_VLAN_8021Q (CONFIG_VLAN_8021Q=3Dn) there are multiple =
spots
(not just ndo_set_rx_mode_async()) where we can access sensible DMA/MAC regs
while the RXC clock is gated.
I drafted a possible fix in [0] but as you can see it is much more complex =
:)

Regards,
Lorenzo

[0] https://github.com/LorenzoBianconi/net-next/commit/87da83ada7e971e78908=
ccbd5bbe104b00654124

>=20
> Besides that, we have an async version of the .set_rx_mode() NDO
> now: ndo_set_rx_mode_async()
>=20
> Maybe the right move is to switch to that ?
>=20
> Maxime
>=20

--MdfTR0cQXIqb+ULr
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxVP7QAKCRA6cBh0uS2t
rM6HAP4vEUylKW+GxS8IVPVtnvo8ifJGlFckeyiKcEy6UKltGgEAh4oUZJBQWo+t
J3nvARr7HXe5TdRETyIQK9NLHTFG4wA=
=lwDS
-----END PGP SIGNATURE-----

--MdfTR0cQXIqb+ULr--
