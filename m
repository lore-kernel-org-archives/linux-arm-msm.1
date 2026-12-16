Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418015;
	b=m/v+yNoWGpwogtLZ6Ys1g0nWOji2kaTbNtqoyZmK980zG149gR8My8hXi2MEJhvTRRW4
	 GpihQBHeCx4kHo+BgTG5tesO+VGeP6aYIlNwO4O+6AviEqDfoho3Hquj4hny8ifkO9sD3
	 sWiMYS0Eco+DWtPWXKyMaKN6x61D3S7oqOKj6mn5C5WKGfy5Nh/NiJ49IMSTFbkYSEjPR
	 2gOv1w6KcBz2RMN9iiZRdy/39nWsI7R34PySQGOSkDFnGdc91mk+xGcZI14eX6YBxNc/O
	 YUdg5oxklx21ff+iiQm3fy9acg5y+AanpAZ3XoPBcJ9C7J+tndVb5BiYcSD2Z81JE2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
	b=FKyYmH1ClYjG6jdU8AccW7jueMG8XB3xgeSx6Q0shAifgNpIMjAS4eDoZ9A/kECmDUFG
	 UhTwcZ/oX50bHZd6SeTeHzTJZJQ0tCF30S2FyhTrjTkkyEVpWF7pz+jtnd8QsYDZKBeXB
	 QPm2QFaOM6uFFwUoUE83pQclnMdTqrzoqC2TNp+Afzig46D9IRKBhDsMf9RkwVE85xhGg
	 UkyQDI8uNRn4trR7gvKiB1NXStMbJZAsha3aDIV/s81sCe7OF7UhdG/fAep/oGfcd9aRj
	 rdZXaX6iu6lwPPt4TkSOutVBt8yNrQ3jDy65XW9HC86ETN7qeziogC4BS/Ll1BHLDZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QweIddWY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D4B606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D4B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QweIddWY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XQEH2646406
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=; b=JBzz3peeVxBSmT63
	YxaHDqCatCHEPJCM2aOiJ2y7UacZh01OuGkUej27DAajLSuCTwKXYzbIhrMYOWJe
	YgqhQbiL1/0nZAsEgQj4+92bYS4eIjwxiM3QCl/gK3LQAd/q09b6Dn3PPL4bEPAi
	HPU+2Lu4CVdBRCRAW3PaXdlw5pjfhEjWLoHmVb6i3IjT/cAJ8cVOrgmX4O5CCdYW
	QtWXRsTeEEOSAZ+MfPbBy8kL7Qn+TYCqq+a6oAQ6T3uTsgawCaHZR0whOZI12gxp
	OgMLzqAFnUOKVlJxPT9nGJ9rNQva0ZWLE1rxkeSt/zDqOqV8ZmbPq7rn+x5YZ07d
	wCzItw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46ge18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:46:53 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7560321e0so20524137b3.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:46:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418013; cv=none;
        d=google.com; s=arc-20260327;
        b=oKAbIY1026+8/be+w58i1i3cr0WvngDeWdBjynVebGveRFNdjXYp5ZqjpF7SfRWBCp
         4oqvrmEPrZopVD08HuaZyucgtWvXw3fqHgX189gjKLr+A6QulwqM5pZNxRRchSchlFgE
         B7TBVUBgl+f4/p1ltWtvg/WvCOZWk+gs85PGOSdJTRS3NCp3aoP8wE8cQ3ZN42lyThqv
         Nzo/s0RJjGBm9xK7WCVzoWkwZw66WYP8zn9o0z+jXiIeZpApMtheZ3ZdCr77UAnD9h4r
         fytpYbxqryWy6E1vGe+pFi1ksuUyVHyfLyR4PxOAoBLz1daQazEhCGu3lYVeymmMBmAp
         Xecw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        fh=hanhMvQQA5pI7j1I2rHms64IXxRwRDnIy79qrR7MsQY=;
        b=j3wkdGRxsVRpiRdqyJQizncgp6k52S9BO/XM2nh6lmuurvCeWmBTAf01K8ofEjZTXQ
         rGGjj/LiudW8zLPdiiMl1Li43IGE/b+BglWfyZixrEnVKzZnpWhOxmweVVxsTe6rDwBy
         knOxEsn7Vc1y0lBp+KDdQp6DkiGVgL/tpFbSvU0HgJZ1iK8CVrJxTu/ti6gOlDirfCFZ
         a7bwPsehuG5/jLnJN4W9+JcX3BX8xR6XmACCWgF8mIq+K0PlnUXZuA4bn2bI2xQpT8Ap
         N6zM83LSXLdC4VX11UutEcOXeXtoBy4Wc1k35L8on0uqdkdF/y7CGQPGYJ6kySz30caa
         dnLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418013; x=1798022813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=QweIddWYFr706zVggo/1/DSRv/hIOKHUxqZMrA1s6hTXgm/ew3VWLocCgn+tY2Z2yt
         aVwQm+KQif6unH9ikCIuFHbg6KE6AQ7NZuh6yQY2iT/H3YVv0xgwxqt/+OxmfwVBbqpl
         8nNbIUqwiFwRAQr/BN3zUmhNT7bPtQDGvOuAyPQBV9W7ATvjwn63FOZMedZeZv8w7OuQ
         eF2vqcdWIiuDSAn9rOn34yWJTDKy7Dmd8jJ750vpP0LpAdSBRw6jrkRsNbA2zSY31pw6
         unz7tzdezMOZa+Sbg0ALW85c5rD7XWg335xoPO5B4tGCbe0cumPMTcKKUndDHRAM6AM2
         5bfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418013; x=1798022813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=fGijW/KNYjIMdAI7/yz8Np1mMeM4OFZPFuEKLEI7fTgCuhn1KWk8UPtD3WdF7kxVqa
         ALMG6or8RbVrLFr6h9BhzQItZ+MC65mUE5uQN5QCLsuJYSNdp/B+uSRTDJ02C4U0+bCP
         0LaRNCoSeoYEB91rKTwICMA1PuWQQaF0QYE0ZD8YqK+Ry3AUrn7w/EZVf0KNadoRjFQO
         ndvKi94cfZ/h6+bJVrRVqrPU+GiuxgwfpcdgZ9mShYB2hGbzW2kjw8sWyeZNBq9wAubu
         8y0m26chkyNBTPlSGnn3muRU0ZGrF+SHTnRj8zvoj5Q49Bq6aQGIjeRo0nwUugWDxbu7
         33Qg==
X-Forwarded-Encrypted: i=1; AL+hErF4nsT0NDLgmfmbIMGiZ9f8iFnfXEcCJmszrdF4Pr9g6OIS/1EKC/TnAQo0XlVP48FDNNR/vJZ6nWLpSRTL@vger.kernel.org
X-Gm-Message-State: AB4q+uGFSTTDtLatGUYI9qdVl75xP4/GJugGABOYWuxWZ2mk66sF8HEH
	xvxT6IQKsJ4G1xyj4KTP+NgMcnc5MafgLidpvitZqEBaTAOf52k80TsirmGup6L/Ve+uBBT17go
	pqfhjc4EuWkadpv/9mkRNXQ56dj6juW3x5pvBYibreP+WAeRDIn7SIfC/QaDoAitqqprAKZUZIP
	z3lhd1QcHstpudnrfsUnmvnpf3tnTErGUAPpAa6k2YRUw=
X-Gm-Gg: AZFdTZcdOz4uiph1RQKcI95RTj71gYpYU4GtLhrMknPNpOiIFKxmM5p1RGN5jwUjM83
	alH7tlzUTFWCD4DHOtr5iOlxWauWzago8zPTWSv0wqdtscMqQUp2pUQIfzVNY5oUja9m3DYnOL0
	a2vXVyEfSa8VhOwWoUodcuj7KlXc09zKETpN9nhIge2pODTjszRcVc/gQevq3Ua3zDSdV3
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id 00721157ae682-8b7c137081amr5361867b3.58.1797418013175;
        Wed, 16 Dec 2026 02:46:53 -0800 (PST)
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id
 00721157ae682-8b7c137081amr5361667b3.58.1797418012759; Wed, 16 Dec 2026
 02:46:52 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com> <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
In-Reply-To: <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:46:40 +0800
X-Gm-Features: Aa3M54rcp8RYeFU01JZAhR15i8PLiKoBO3WbGDl9g3KB6l6gvfH04D_zSzUpsvw
Message-ID: <CAPTcHHS8=+qfho+B++x8Y-kh=bPeT9c_4Yta_Lp=vVjhssYjeg@mail.gmail.com>
Subject: Re: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b226c1d cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=SXL7rjNRmSH-GGjPDFMA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: 0nYoUcHvaHd2wWTRLrjMoQLhSZXXs2wh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX230d0aXZAOcx
 rMPc6dTjYnkAs5my+beGqTuzcJH1pyA+reYhj05gVksNty91llkx4HzozqC81XlPg6vh5vvG1ED
 5B1JYDPQNrOy5qpCDv4PF3t549218cc=
X-Proofpoint-ORIG-GUID: 0nYoUcHvaHd2wWTRLrjMoQLhSZXXs2wh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX1QnXDr5VGZJ/
 5zRwojFSXa570G65V9K5m7V1HGDGz1YdFAUkg0cDHfUtXUDjfdp2A1+guaVpXg/F7V6DhN8zH1V
 ficJgF8i0jpus17Xuh+Dv+TYoUmItoQx1OcOhNUJQwri6mhJ+IQHdOrSWIGj7bRYSX08runvpgG
 IZxygoKyHoNAq4cR+KXg4JDCJUNBKnRjp63sqjZ09N8mOCcVxH68UWL396+JTzQQhkH3OVmDmNs
 dz4cEmJKnWHrlErdKeCQxnSyLB69iusqV67FoCubSijYXJmiyO3ZQHN80QSFPIp3XIOURbxm7H0
 Qc9GOPOJL0YC3qpXd6ZjRlvlrQxV92gW4/9QyiesmCUR0W2iPivaub5mvOsL7Z0UQSTl0+PyUtq
 AeKUoid7SRsT95ysaxUu83GUocFW+oPG8IhtDhxMMxV0Iu/usBdOIdn8rFCjmZZEh5xzKDvjs3+
 xhNZiu2USZE15V+oQyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160042

On Wed, Dec 16, 2026 at 4:24=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Wed, Dec 16, 2026 at 02:38:12PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
> >
> > Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback d=
uring DMA reset on sa8775p-ride-r3")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
>
> I've given my R-b under v4[1]. Please carry over the tags even when
> using b4.
>
> Bart

Thanks Bartoz, I saw it, I was thinking the b4 would cover the tag
automatially when I sent new version, but it didn't.
I will add the tag in v6.

Best Regards,
Hongmei Xu
>
> [1] https://lore.kernel.org/all/cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5f=
p7rgyldyn@wss2madr4xrd/
