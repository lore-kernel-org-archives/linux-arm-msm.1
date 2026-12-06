Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560372;
	b=Sx/IiDEuj7nMyCrR4h1mMgtRevqfhvMBW06TJ+1Pnc9MXkMI0jjAIqxRAKUORxHGGcMw
	 mZjU2S2PqLk6ckb3xDKkIE+PuMQeuM3+FA7gKqea0HhOyjjWegZYUtA9G1qCRu2ItD7ll
	 UJh+Tu3uPzK6j+VGaDH3QkBatfmRUzMBbcaQAHVi9B/VElWKKIzHkKWUJ5wm2/cz3tJmh
	 DZQADx278xFILd8BOrHY4IRB67sxDICvgr/biMDuF6lUHQvC864dMFgbJOassoX8kwq8g
	 KVIcTH1eOR1QohvH+hS6VKlLaB4ofVDCscZvsftZ6jcbBJ/LOcYeBDJ1LcY5DeSKAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kmwZ4SMq8cD78k1Cvt+E0P+Wt9K/Dsjp/8UwNAOtBos=;
	b=y/OVASmLDvwtzGqOizp7xdZEf4cV+OPhOpD+ZAGptODZBZ1VyY4Cmp+45M6EByDufuK0
	 JDXaept/LdcuNuFowoLEoyBqGVGoXfk036Hab5UdhIuDIUbS+AOOhgLWriNWRJLDa0Xka
	 VtkQLfHC8D2kqLMIOiutOkw4EpoWDlwKdXRWv8RopFnvMW4P3oeRrccsHB6fSGc03ooZF
	 Ytp3WAwOjpnFrxhi83HX7K81KrA5+bHkyADTFHAi9cloyR/hhuwN/uSCNj999MjDjIPNC
	 LD7De2uOuS/iMbCW9JPBt0cUsteEBzLegsdrAnzKbCv2H5g5vIi8ORWya/k7ggq6gaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DdHhpSJB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCNHyNC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7147606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 12:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DdHhpSJB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCNHyNC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL2Jo4150334
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 12:32:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kmwZ4SMq8cD78k1Cvt+E0P+W
	t9K/Dsjp/8UwNAOtBos=; b=DdHhpSJBv5g/ox1MIM9NVJV07s61bkaSTpvLdNiJ
	6AbCeU9BojEEOdaCeTB1f+DdgdKwQgL+6VaEzQ21V/C4tw0aqZQ0kiPGc1KVW5Ly
	ljPfPEuRcL9o/XrhJuwNxcRhUXyuOj8dume3YAvIil6SW8/ItSRSny+a0cgblCkP
	wEjDkw55YyoUyuG2uVNROSlguzdA/3dJUfGTWUmQ2fP+81mBSphVpqD8xAr5QGwF
	NhSFoEsrpK6/8k4Mf0qcQlp6p2PN4Ml5hRKYEbv/3AVbSnO4dpHoXTrdi1QobyV9
	OQvaM1jmzH2bXjV4bz8UnvgrxUgsZbwjLZTcr07b1RwpvA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtkhu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 12:32:43 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd762487so72877126d6.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 04:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796560363; x=1797165163; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmwZ4SMq8cD78k1Cvt+E0P+Wt9K/Dsjp/8UwNAOtBos=;
        b=XQCNHyNC5uEQ1rQv4u8DTxkLl5pMrVTF+O3xkk7fzKisky2yoqrtxWoIy8bw/bwr/q
         5a1z9ddKZs7boH4F1/f4LmqitEVjWQ8Lri37nJCoHkYl7hMwK6liRv3Ku+hKntW5vVHE
         5xM8dKC9apLn4FZ/ZEN+2YgpxJB+ZVtfJQx7CWkjYY0fC6viTr71WkT0W1YClkBJfLaL
         ZxsoL0SF3AE7pzkVd5LMur26QRaWJ73lP4APLx/nksgP/VBXDYNmZCN6D+h8JBV/1W7q
         9oDrBwDeKQLjDF3kHIaD3HRp1EO0G4tQlvSbE6+0+lrEx0w5JMfLfsWBVcA9H0NPk6BP
         ayfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560363; x=1797165163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmwZ4SMq8cD78k1Cvt+E0P+Wt9K/Dsjp/8UwNAOtBos=;
        b=PrWMdlTEDcqhWtIoqWEkif2CB4L1of95gq9pD0ZUUL2YG1Itb7IyhIgEjCDa1y1j+A
         YwTN6kTC0xGaetBlWRe+KdaKy72ui3KXGfikUIrwNzze42/Hk7Cxz5h/E0y46H2U6fpk
         F9FOTpgkTu3RkIqROXKBDVpnPP4gFE9cBRqz2U13jhheQG7oe8P8ldHcBiHvl3d1Inmm
         hG8nXjh6RdArChUN6iE+GsE/6MBNTMvXMWtu3R2cNU7jtTKzYgOYh/CH5PfcaYFiZHbq
         vF5qg+zBnsdg0a0Ez1sXFANp1yi7oUO0+tCYKLhM+5qG+UWBh3i6NKv5JY1Uz12wNu94
         l4Iw==
X-Forwarded-Encrypted: i=1; AL+hErFA0CXmFaOvFmLh2zPoQDrEYSHYqHYG+6+tf72RWeK4ta9Kpgbiqx6koHB2B0VMB8Z0W/adMPhufESDP0OZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+wJtIrGGE+NFvWZtvAO9vfF0u21lUL1kqsplZVjkBiHI3yOa7G
	afyzpW/inVmKh/YpFBj91aUAb5Gy7Oj4eTSriYFJfjj3z3mDMG9oY8L9dfZvMjY/oEJBsYJ5Jqt
	cgzsI2X3kNgDsTvn8XI/lH3VR+vqskX0ZbscYoWVUkiT/k1NZE/mz46F8DVdmOjm7zGWn
X-Gm-Gg: AZFdTZctIN6JHMOFbUWMhZxIVIAsCM1MaIFMkDZVH+r6+4KVKn6qgop/jQpfDflUzh4
	GDvvVlOAInjYKNJVkVLWDnvBHQoNiFF5ElPeqKntI9A87EWLz95lGerQWgCLLr2zVpmPU8mIlly
	lpKFSzj1FG7ewS/gExF6g85nOt/J+L+T4vBjsRl8aBZAAdVePo77UBAbW4UP1GOra4qDHgMrvI6
	m/h6CqG+S4uG8WCzw/RqRPgVaDRlhaXBNpColY0xpPWm62eSTInFGT75fm+2TPoR3j8FztlQKJO
	r1HCtkVc6GJ+d6tsiVO7cq9BXLpc26+1JKnIG8xRLz/d7SIr5096z5Xk+acqr+QoUbSUWqPfq0x
	k+51/zMyJ7zGVbRCjohmsfo5SW6vrf8lc5hca3o678Rep4VANEYgBLip+34oW1g==
X-Received: by 2002:a05:620a:2725:b0:949:6ece:8ae8 with SMTP id af79cd13be357-94a82e1b956mr1114883985a.71.1796560362890;
        Sun, 06 Dec 2026 04:32:42 -0800 (PST)
X-Received: by 2002:a05:620a:2725:b0:949:6ece:8ae8 with SMTP id af79cd13be357-94a82e1b956mr1114881185a.71.1796560362351;
        Sun, 06 Dec 2026 04:32:42 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm204378985e9.5.2026.12.06.04.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:32:41 -0800 (PST)
Date: Sun, 6 Dec 2026 13:32:40 +0100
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
Message-ID: <axVV6GHVE0IyufXP@lore-desk>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <ab898725-46fb-4793-82b5-8a9aba269910@bootlin.com>
 <axVP7a_l0kHA3ASk@lore-desk>
 <40dbae2a-5ca1-4f04-b48f-a74aeaf11ab1@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="BRLEAEP3fPCv8liI"
Content-Disposition: inline
In-Reply-To: <40dbae2a-5ca1-4f04-b48f-a74aeaf11ab1@bootlin.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOSBTYWx0ZWRfX/YdUdtuDl2G1
 k546sFnVgRPepcy3wh5WLpBROO63DcGu8g/7tiH6PzQA7owp9xsD3dhmUPhr2TD0ghVe6PJas2X
 wvRwpn07BSz+JgnV3ZLLrC1U0KfQtZqEPh1uSyjlO6/5bkZ3CCKLRQMyIf1UW+5OhHGaH0JVrIK
 3k1K57FwLd2k7qPuAo67wtZCjx1TXDCEjn4XEI24nKVKpTBDpgMrWlqtFyGAugSk+oGDOaMC/go
 0TxXmoPJpdqUYR1iyYF/hxP2nHVSNbjCelmxkG0kmEdXA6OAY1po76Krn0+XdtIyC9CrMCJMs7p
 nsha/8iyVHCigJRaHko9TDfbg9MFDXW1koW3duyeiLvA6LmEqzmbvqnjPZ00qQTFYpllAx/FbFZ
 iJZ4VwbeuVlrIAVqNSGs7copmcweamz6m/+ujJJNC4Yo+Pvn0IFNU4jaYLtrfIhhqH36l8Yk3py
 KBBQVAJHwJmFeja1GSA==
X-Proofpoint-GUID: HOId3rE8vnIEyL12iB4kpue_MuwMi28l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOSBTYWx0ZWRfXwoy8xUJm3mOT
 vbgHauqmn7mb9TZhdBPvxBiRqOLr8PCdQDzBS5yMSBOqf/wRbcBbZOJ6lLTAAgZ7s7IeZD7gqhI
 KCNuu5udqkVh7OQzZpuKVglOQL/szQ4=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b1555eb cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=-3Eomzg4ud0mpqTE3PkA:9 a=CjuIK1q_8ugA:10 a=OPRz8Pm1ynBk8atnC-MA:9
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: HOId3rE8vnIEyL12iB4kpue_MuwMi28l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060039

--BRLEAEP3fPCv8liI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 06, Maxime Chevallier wrote:
> Hi,
>=20
> On 12/6/26 13:07, Lorenzo Bianconi wrote:
> >> Hi,
> >>
> >> On 12/5/26 18:31, Lorenzo Bianconi wrote:
> >>> stmmac_phylink_setup() allows the PHY to stop the RX clock in LPI
> >>> whenever the platform does not need RXC in LPI and no VLAN features a=
re
> >>> advertised. The VLAN feature check was only a proxy for "the driver m=
ay
> >>> program RXC-dependent registers from atomic context":
> >>> stmmac_set_rx_mode() and the VLAN filter callbacks run with bottom
> >>> halves disabled and cannot use phylink_rx_clk_stop_block().
> >>>
> >>> That proxy is fragile because it changes with the advertised offload
> >>> set, and it does not cover CONFIG_VLAN_8021Q=3Dn. A filter update whi=
le the
> >>> link is in LPI with RXC stopped can be lost, leaving the hardware fil=
ter
> >>> out of sync with the software address lists.
> >>>
> >>> Since the driver cannot know whether a filter update will happen while
> >>> RXC is stopped, keep RXC running and never let the PHY stop it during
> >>> LPI. A platform that has verified its filter programming does not need
> >>> RXC can restore the power saving in a follow-up with an explicit opt-=
in.
> >>>
> >>> STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is now redundant, so remove it and its
> >>> qcs404 setting; keeping RXC running everywhere supersedes it.
> >>
> >> That would introduce some power consumption impacts though no ?
> >=20
> > Yes, you are right. I guess this is a trade-off between correctness and
> > simplicity of the fix.
> > If we disable CONFIG_VLAN_8021Q (CONFIG_VLAN_8021Q=3Dn) there are multi=
ple spots
> > (not just ndo_set_rx_mode_async()) where we can access sensible DMA/MAC=
 regs
> > while the RXC clock is gated.
> > I drafted a possible fix in [0] but as you can see it is much more comp=
lex :)
> >=20
> > Regards,
> > Lorenzo
> >=20
> > [0] https://github.com/LorenzoBianconi/net-next/commit/87da83ada7e971e7=
8908ccbd5bbe104b00654124
>=20
> Quickly looking at it, it's complex but not as bad as I expected, this ca=
n be
> a nice series on its own :)
>=20
> It's important we get this right, the RXC thing have been a never ending =
source
> of problems with dwmac, and we have the plumbing in phylink to deal with =
that,
> I'd be very happy with this being behind us !
>=20
> but hey we know how it goes now, 3 patches in a small series, a few sashi=
ko replies
> and suddently we have a 20-patches backlog...
>=20
> Do you feel like sending your more complete change ?

sure, I am fine with that. I will test it a bit more and then I will post i=
t.
I guess we should target net, agree?

Regards,
Lorenzo

>=20
> Maxime
>=20

--BRLEAEP3fPCv8liI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxVV6AAKCRA6cBh0uS2t
rIDoAP4j2qcObBzrAJVoLubJrEC2yNJDZIHCrTzRhrl0MiiYxAEAoV+Cdw2fkwDu
uZqTy3gGFtul4NNPBOMdZ9HncosKhwc=
=rHP8
-----END PGP SIGNATURE-----

--BRLEAEP3fPCv8liI--
