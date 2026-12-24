Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102432;
	b=RJbnZ44RmrFNlaNZK/E/IC/PXl2M89aCvYvYOujk/q5q6LMgXgxepwhnZyU/oRmTAcZN
	 d1Rzr9gYp+ZEmBcgX6VCcuPNkUlRpXG5TP6IFUEPTR/kqhdMgnLm4cObq54fXoK2IAMbl
	 m5ChvJM7eiQr1PnTX8ClRoDBlhD+xiQ+u8uJVvfuvWwLP0JVmwZbxMQ3ZrqYncCzBJPIM
	 bnKPCtIL2aSvP0/WmRfCrnUf2M5RpRRqHa3G6jbSBSMQxxj5Dq6RmssOTELKKODe2NVnA
	 WZFOn+rYkWSAd/THedSClh7ubLE4/QK4I430ugQlm9zTuttYg04qFdhGa0bmjjCu8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=;
	b=RKshQSXmZOM1rgAkw/iP8vX/RDX6IEptnMwLAhBacQ7Znv9WD3XD/cmNLtdX0TidvmIl
	 1EXdc66zIM2HFtNY45unJ7S5LqKBQ7A96cc5ltLTqrSXVfH4eWf7zgn5krLhuUPklO+Wn
	 H84coE2pqV0cIz9NCXF5KOH/zY44o6eKDHlBIDDqM38McBDczV/l6SpBYWOxrGL1OVySM
	 hYup1BtPsN+TvdR/xr7cy+/hqUDDPb4aCU1glv2f6k66Taopovqfsjgu3sy/cmdnkwGZI
	 bPo9OwJ24rKlNYKeW+HaurC9+gwZXnzbfm4tdhnfXr1CzOPEHMesKTjBeyCGf33UIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fE+Ogquz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XItLTcJC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E5F606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fE+Ogquz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XItLTcJC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOxQ3860139
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=; b=fE+OgquzxMvGBnC9
	qMfMtmHYJEkmdzPE9OYyaTenmOYHr5QGdU9GK4kegYNeM4395AwwVuSR0jcj0gw6
	XC1QoF0+ZpOqZrVVs0/CuZKuiCgfKCdF0p/3KxVwAehlluqAZxZRJ79SOvgTvjvu
	m5KyWhWSHwu1ojWUuCec2+WTAVDNRb4Kas0O3gziRb2SgrISk2C6tSv2gfUHDlMk
	SdvGsPMQg+lUdK4ZmaalFp8mYLluFYbrc7vSzcBcoPmtIo3yNjjWSMuzzUVJ2hk6
	23NyvmzMRWbdE0rFwaRa1bv7SemYD/6Gm3doCIbazb74nbBQT0nYLuGSzOl5CY3f
	3KVUjw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2j1ke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:53:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba327a527so3632488a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798102429; x=1798707229; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=;
        b=XItLTcJCYCAngrDbZeC0bYsojgWZTSyTRQIcGCV9jxlwxtcG65NYyaOmSZtMZuw5Qo
         rdN7unqlZZD6eloSU8qhGt3LSpFVM/QYmkoGsQxqe96GqfNBh63WV9TAC0n2cdBXje1D
         Zh2nkERA1c5n/Mw9WBpFv44ko1//NPhVmgRFcHvQWdYiEqJxwBVa9X5bGjWZut3LpYVD
         HnFlMdJsv2y7uSmksvuFac/F3OqCpG1W/I3vH6qJ+gIHnfCTclaeZuOnmpRdyQtPyNpb
         jc/I9d+DJDgaT9nr6pTr4MFmZwKhCV5Pcd0O0n8MZPs04bA1j+17zKGQ+kDcVpUI7gsi
         6JbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102429; x=1798707229;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=;
        b=ckP/BblaNC6/iUQVPBaLnaTmrLUt8kJRnHzy76zeuDSfxV7KvwNbOCAoFglIQfjzja
         Z/ocjIh8AsZTo8qsmel1ziMDHHNMlsS+7A17wvqBFtplNMingtnvtPooNbM0+gqyd3Xy
         LPT9gE14DYEbFfpmU4tQZSRoyCw02C5DTcIWWqHFNeMKJ8KMv4maCKMvBCCIbAjdpR3+
         oy5T0j+ia0KwGBIISMSbdCMCGVCAhxoCia8VDbr5a/M203cU8c/EvHeC3ss1vCK3bScm
         zT9yXXHXcV+AYTa+Nxs9S0qTdoVvH/CC2qtN75X5u0qFNt2H0AJd7cWUVr+X3AKchAXS
         0e9g==
X-Forwarded-Encrypted: i=1; AL+hErFE2Fl8w5c9ukVFs1nWN3GXSF3uWXIMnQ5ZCkdesDpqRVUKNzmEIDFuskEa+jmkSM3YZB7nM7v2fix5Ijj+@vger.kernel.org
X-Gm-Message-State: AB4q+uHs/v4sxaLHHXBMz9Dtbge5m/FQBxSEZBIn0vWbDfq8ZqOUzVFR
	NK7Sph0ykUN2tzCIvdG63/1mQbNLpN1TzXj1uhhCXkZO8ivrv8GeC/9E2MT/Q560obZ7SoAh/OR
	pbRF6EawCpk6tQRNC/Fhnjn/RwKgtzvVEwujSOkoNL89lfVqStstGu2Bx3qQKeZQVxwg7K5+tno
	Zd
X-Gm-Gg: AZFdTZdMhiAsIn4bekwZ4pxVQW+DkfAPYxVt+gcEQ9OmdTO3BCsVlINzJaUrYJHEpgN
	aO3oB9PwES49P9hUNiaNARp3XMWXGm6Qb11j6YwdSrtjBJl48Q9wUSVbuDFqjTMxUFbtCfn64+N
	0ccdhBCPNWqV6nmCG7RTJcKN2SH2ebqD/YRzzI2loV9yuXJRS9SI37orSiqk63xB1zqhbREH9Om
	MuK4gIV6+ucBFBAVa2auqPnD8VN2j36c0awrA51WbSBLXeKcjyZ8A/BlxZygE1ChN+Xq3UBZu5O
	CBLxTzRA9nfoacQgUgKfVcoPDK6zlCmmgGpgtK9hpleIh3qoZ52PnQ26VntYln9x92WI6/fVdpH
	nCRk7HWABMzoY78Fhh5AC5jhjNM+muKuZMKsaAYe8tVhYJr4OIyhq2bt8LqKkE/u3ZYwLloTmXH
	KtN8+a8/abNj2lhchmM54jJAdMDQ==
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr6947947a91.51.1798102428962;
        Thu, 24 Dec 2026 00:53:48 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr6947930a91.51.1798102428427;
        Thu, 24 Dec 2026 00:53:48 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm28358777a91.2.2026.12.24.00.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:53:48 -0800 (PST)
Date: Thu, 24 Dec 2026 16:53:41 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX3QEErCV78O45
 nM/qlJcgqHm8iWpsvA79EWOq30aInvYSiLYeSrgGpiT7M5+9Qw8ZFHjtUCAls54acgPnHAJuiz2
 d8Z7Gzqy9lMSuAmWqt6oRAJELPh06vMwFGwJDo054hDIeQUV9m7sQvZ8c/my9bBuaxbW6onYmTS
 QDxvRmTcF0ybBSauD+8KYj4r8ny51X6JexNMAsSFsyKhRjSKy9buNLUG07OXX9/0s1v87r69/M4
 IfmdAvZaujXTfnyIE/6AblldkMs4oIml8O+LTDYPuWK9OO6xkoKqznRW2BiBwqYWteOA8xrd1DE
 OY6WtaAwrLSlvPWb6as5La/GYt5DBp1IwBWtg0X7g8BF+hz48sCQE+geGbejrUrI5SVSfaYXyP6
 Lhh2oVG5whBx/SoOBGFfj96IKhchLYkd1RK78CAH3Oy8u2b7WLM5aB1o1mr6p+LfTxUNF9FqfSN
 5mcoNootfPHKSQV/eRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX63zA3oGZfDM/
 H/VhITijjwyuFw8Ee+piZRGc9m4jvek2OOD/bpXIBGJBK0vhLwPk5znnHyo1tBNUl71PKU87T3p
 9q5B/+gfOK1zw5Rl3IT1E6azIdYVkqE=
X-Proofpoint-GUID: WrwZuv__5qTLz0NKwyhHvIHSCiGMjjR8
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cdd9e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=73wBTDEL0XAg__kAccIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: WrwZuv__5qTLz0NKwyhHvIHSCiGMjjR8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

On Thu, Dec 24, 2026 at 03:50:55PM +0800, Hongmei Xu wrote:
> On Thu, Dec 24, 2026 at 1:17 PM Shawn Guo
> <shengchao.guo@oss.qualcomm.com> wrote:
> >
> > Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> > AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> > misreports its speeds in the PMA extended abilities registers. It
> > doesn't. The PHY in question was described in DT without
> > "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> > phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> > Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> > 1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.
> >
> > The fixed list also includes modes the PHY doesn't report, such as
> > 1000baseT_Half.
> >
> > Read the abilities with genphy_c45_pma_read_abilities() instead, which
> > also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
> > mmds_present so that this works when the PHY was found via Clause 22,
> > where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
> > phy_probe() disables autonegotiation. Keep TP, which the fixed list
> > provided and the PMA read doesn't set.
> >
> > Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> >  drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
> >  1 file changed, 5 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
> > index 312bae4927a8..a3c57350d0d7 100644
> > --- a/drivers/net/phy/aquantia/aquantia_main.c
> > +++ b/drivers/net/phy/aquantia/aquantia_main.c
> > @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
> >
> >  static int aqr113c_get_features(struct phy_device *phydev)
> >  {
> > -       /* AQR113C does not correctly report 10G in PMA extended abilities.
> > -        * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
> > +       /* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> > +        * haven't been read. Set the MMDs needed to read the abilities.
> >          */
> > -       int ret;
> > +       phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
> >
> > -       ret = aqr111_get_features(phydev);
> > -       if (ret)
> > -               return ret;
> > +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
> >
> > -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> > -                        phydev->supported);
> > -
> > -       genphy_c45_read_eee_abilities(phydev);
> > -       return 0;
> > +       return genphy_c45_pma_read_abilities(phydev);
> >  }
> 
> Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
> now it totally relies on the PMA registers reporting 2.5G/5G/10G
> correctly in case of C22 access for a C45 PHY.

Being found via Clause 22 doesn't change what the PMA registers
contain; it only changes how they're reached. These are the same
registers phylib reads for any AQR113C described as Clause 45, and for
any Clause 45 PHY without a get_features() callback. If they couldn't
be trusted, that wouldn't be specific to Clause 22.

On Nord RRD with the PHY described by "ethernet-phy-id31c3.1c12" only,
i.e. found via Clause 22, the PMA reports the same as with the Clause 45
description, and with this patch ethtool shows:

  Supported link modes:   10baseT/Full
                          100baseT/Full
                          1000baseT/Full
                          10000baseT/Full
                          1000baseKX/Full
                          10000baseKX4/Full
                          10000baseKR/Full
                          2500baseT/Full
                          5000baseT/Full
  Supports auto-negotiation: Yes

with the link up at 1000Mb/s against a 1G partner.

> It does not bring any benefit instead it raises risk if PMA registers
> can't report correctly in some corner cases possibly.

The benefit is that the link modes come from what the PHY reports,
rather than from a list in the driver. The fixed list advertises
1000baseT_Half, which the PHY doesn't report. Reading the PMA in
get_features() is also what Andrew suggested, and what other drivers
do, including aqr105_get_features() in this file.

As for corner cases, there is no evidence of one. The misreport that
the original patch was based on turned out not to exist. The other
fix-ups in this driver each correct a misreport that was observed. If
an AQR113C that misreports turns up, it can be handled the same way,
e.g. by adding the missing modes after the PMA read as for the AQR105,
with the register values to back it.

Shawn
