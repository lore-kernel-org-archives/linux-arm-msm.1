Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008856;
	b=L3/l8YWFBNDux+/kmhuIfYW9D7QWkHjBg+s/QtAVvT/S9Mn1LWfEAcOznEdsFWiVPeCW
	 UFpJD692OGqoi0vY3CG+W6fjMP/ph+VzuNSQcVGnSTlzjM11aO+mWLXHkExoo1EhAhSJC
	 beX3vc/1mflksHfU8XeBk1Eg/I/kdPbQhTCE6ywixJfsytOlHGTo7p7lu5p38aGxv1qr+
	 /5dM4KNpZYysMDH3OYEiAeJc1116i7Gi9cPuaBON88o39LXABSHkXluYDYQi0UaNED1Tr
	 X1NsPwxtOqmhFcvegt0HhOK0+fOx23y5WEFy6UMSRFLjetr/m7VnSQWmkXs7mEYsPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8gRCpGs7+/erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=;
	b=VUtSS4jQI+bV8aTeZp1TqPnCZboMz7cMLf/A/oz7eAJpXkoDoPL0q6srO2JNgo0dE1/m
	 HKpJZJedf0fW9zx8VEdXA81wzaTPPSAHOHDSooRRGpWqIpr0xRwPf1nOnQ+fEofQ3xiP5
	 gqfzcr9x2S26lDrfW3cbW3vOWDfg+zU4KUNKPuu6Cn4MGS7HO8a8xJB+2A6EwZYBbPORw
	 CqEZ6a44/h4nLLMRX/5mOrHZCmB8TtndiRB422RtzI+BEbIiScVXet9CxclmrkKujDOr7
	 vjmYvCg7HUaqiieyqM1lVTaG9tbthxhL8Eroic5g/LH2p0EryAYPmZrpnxfDuNhDciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDDsnlvj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvEZKkDZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2180E606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2180E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDDsnlvj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvEZKkDZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuI2j2579050
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=O8gRCpGs7+/
	erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=; b=KDDsnlvjPBhjxzbJeYQhnFpcne5
	R/v9GtxHRCtH8JRH3zl4G7WkU8Gp/3an0ptc7eR1r3haqIN7ZRiPRI5uulYP5FPh
	2fvc203UQe2tctKhbB1FHv+tse/EgfDGw6Wy+iLpMQETTyvlS8s0FJKrdn91Q83Q
	+TdmhWC2teRO1ze6kJD7lJOLD7KgCfxsbpZSmtOVcstq1Yvpj1DNBY9rbjSu0RoI
	7eShRtkHJa5WmmsGor7Yo25qzNshzciM/LuR3hHUg9MJeAn9IgtreWrWcHOJzWuP
	ke/5V9A9w5NErn9qAvoRWbGeAYTcvZ58J9/A0U1RQi0lK8Z0EJCrGCBJbEw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukjd1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:07:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1010999a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008853; x=1797613653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8gRCpGs7+/erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=;
        b=dvEZKkDZLDr+NmwrNvSdhPeYwX3KHgIRokAHXZEpGRq7vd8O7LqurjUV0KPfgFGLZu
         +JDhhDHiIeDF13WbjXAKBM8zC7qKljmDcVLFLU3droP2lfhSsggP18CbV4ztUa33WtfC
         wQuXmNq12y7FbwoJR7d1DIiBaZKPdZMh+25W9tMcEnXkIMWndPpFlR9wY1HqrUlOVFTh
         vNntTqtqGhro6btC+o55pvcEobnBSp4oxCN+yIg8C/wIkPwwATHBDOtnzq1rryXVGtia
         9FPoz+J9TRU93ZSx6rd7goUkIFGRwfj448nFmYEXVgizG8si5vBd3rgFAa+KXMn3Xbtr
         9Vrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008853; x=1797613653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8gRCpGs7+/erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=;
        b=uQl+QK0Igd1nBQ/Srs4blkHbVgwfcmGSM0sxZEtIZpN7b7mN8kzyfrMIITCi2xqRU6
         nRLKDE8Ob0793zuEjjvL2Tg0Y5ta4Rmpi6tXoc45A777TBNXDepUrgBkrfIK33b6KWj1
         +Ro3/ONCDjqR4bDv5m02aq5hFQIW06L49KNq23YOUdlLKWrTB83cAVxCR4wqksqfcPGb
         ZHxz8kjdTSH0aVMjw7Tw41OOqe0Mkk7yJ1ebaFg4SwlP4stfW9lAeejqp/AQ9neap0E3
         azjtwgWHaYK5BXUPCTytoiYjcjGjpcRXl4s74FHEzW5lGnvlvX75DKr3dJqdLxvaTFmR
         LwMQ==
X-Forwarded-Encrypted: i=1; AL+hErF1u/lEtKvQqaZW+o5ZACx6MabmD1iFjf6+dz97L3S6ccIMO7jLeK5PX5WLFCOV/du5V7MftWc/t2c56p/I@vger.kernel.org
X-Gm-Message-State: AB4q+uF2R9TR+cCuQpYMy936pnaZu4Lo4KQNCiX70UrPiKSGUOXuX5X7
	9aDu/8s7vaLjbAVaUjJvw9hDotqOO/G+IZJwfq4+dkCCCpiVnm0HFqdoWwtqpWFGUIGr3qp7hiU
	6g2Wgd9UborB19vI8ml0cAhUyagpjppUIitKyznlZe0INF3/x8ZytYMcd6soWvrQJiSdS
X-Gm-Gg: AZFdTZfJ51xtSw/R4rLR9CniYA0XFw/CZxX9UU+07wzVnI2EMm/bp5K6mBD54OESWKR
	w2+g8zOv4YWEMe00coQUvylJ6qGZ5WXS0f42IazQ8xGMBM1K5ZfP16jsPFsWfzjm/F09Qty8rhF
	dzfyVEiCLVphR7VocGzh4WKjDKbebw6p3Eb4dAk2DPDrm68TTeQ5oVQyS2RfUC6YhCQzRaAEJwt
	MyoZpLuhZ4uWD7KsWQO8X6Rxcw2BKyRK8j6rXuJsBSax/btCJ/2xI482sZTFYKLrRWrZ2CNECGq
	JZZC5j7CdGgSXXPmdUf7psFLPI0/8X8IrTcz9Li0eB0/ZmlF9v7enFIXheY0r8qeQAQJpAkAz3C
	jP89VSZNfN1px553QCcUZYErGY+pJbSI3qXV9Iqhax8HHm/vD/C5bLBm4DAgXxESlpxDhmdzL
X-Received: by 2002:a17:90b:3852:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b8ba804188mr2690685a91.62.1797008853212;
        Fri, 11 Dec 2026 09:07:33 -0800 (PST)
X-Received: by 2002:a17:90b:3852:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b8ba804188mr2690642a91.62.1797008852511;
        Fri, 11 Dec 2026 09:07:32 -0800 (PST)
Received: from hu-anane-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f254cad2sm2200968b3a.39.2026.12.11.09.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:07:31 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
        dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 1/2] misc: fastrpc: query the dsp capabilities during probe time
Date: Fri, 11 Dec 2026 22:37:26 +0530
Message-Id: <20261211170726.3263052-1-anandu.e@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201104847.46613-1-muralikrishna2444b@gmail.com>
References: <20261201104847.46613-1-muralikrishna2444b@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: cGtrp0HvNoWuDL2FW3bMDCbKOBio2sec
X-Proofpoint-ORIG-GUID: cGtrp0HvNoWuDL2FW3bMDCbKOBio2sec
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX/46U03Xwhy9A
 Gz29N083vXUAd+lZeQ0fQ5qQRLiQm7VjRjlsXM5hnGOOXQbfqDoUrpNQ5qkTq4uR5TymEPtM1ff
 tf/WwbG2k281LibnyAb14pR67s2r4941KbRhfyBOtaYGwv2BkqS/Cz/dNNzLFBeQzuEq+lQd7DT
 GC5pnYD+oUNOX9+9GRkAtjfdF9wEZf1NlBlROhIupmkiEpUlW3fMjC/y2ycVvZxShKdppNqH5/y
 mmuAjvlt0ZtHdFjo6AOreTGIfRaKKRisj7ss5yCrzb+T1xrDCinHc9NMH5Ff/5M/y0zucQQvwTq
 8ar6U53rzqL0Nxi3qesc8ZFR3O0hZXA3fnwAr02QvNyMwbEO+o/kaLBs/IY4tGJr5zOhOlDq89x
 Uc7Yq2LLO5W1gxu+17O9/UZ/2qtdlp5f2uq5oMuzgsTAGPj7/8DiTWHQCAJtEcwjm/BnsulW+Yr
 Rnb8CCL0KF30EtR+i1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX/lqNqAElIt9e
 B4t0vkZ4FpXvhp6J/wnSpbKdlDiSm9Rdggmq2PDMTPaENPiJRNbZthhovTBAwvLyYJcVL9vupT1
 I7POaic/WCV6YTzR7RRHBNqHrAXULMo=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c2dd6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=hDJjOirhyjLFdGVp-xIA:9
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110068

Hi Murali,

Thanks for the very thorough review.

On Tue, Dec 01, 2026 at 04:18:37PM +0530, Murali Krishna wrote:
> I think this abort path currently deadlocks, and that the series makes
> an existing bug much easier to reach rather than introducing one.
[...]
> Vinayak's "misc: fastrpc: make put_work scheduling lock-free" fixes
> that lock, and I think this series needs it underneath rather than
> alongside

Agreed, this is a real deadlock and not just theoretical given how
often the probe-time query is now in flight. I'll rebase v2 on top of
Vinayak's "make put_work scheduling lock-free" fix rather than trying
to work around it here.

> There is a third change in this area now, too: Shawn Guo's "misc:
> fastrpc: Keep compute-cb devices across channel removal" [...]

Noted, thanks for flagging it -- v2 will be rebased to account for
that overlap as well so we don't end up with a conflicting teardown
path.

> Second, a behaviour change I did not see mentioned. [...] Queueing
> the query only for ADSP, and leaving the other domains registering
> inline as they do today, would keep the new asynchrony confined to
> the domain that actually needs it.

That's a fair point -- only ADSP needs the queried attribute to decide
node registration today, so there's no reason to make every domain pay
the latency. I'll scope the async query to ADSP only in v2 and have
the other domains continue registering inline as before.

Worth mentioning: we have several more capability-dependent features
planned on top of this series, and that's actually part of the
motivation for moving the query to probe time in the first place --
having the attributes already queried and cached before any device
node is registered means those follow-on features can just consult
cctx->dsp_attributes instead of each one re-deriving or re-querying
capability on its own. So this isn't only about the ADSP node; it's
laying the groundwork for that broader capability-driven direction.

> Which leads to a question rather than a comment. [...] Does
> compute-capability vary by firmware image at runtime, or only by SoC?

It's intentionally queried rather than hard-coded per-SoC: there are
more capability-dependent decisions coming in follow-on work, and
going through the query path now means we centralize on "ask the DSP
what it supports" instead of growing a parallel soc_data table that
has to be kept in sync by hand for every new SoC/firmware combination.
So while compute-capability itself may happen to track the SoC today,
the intent is to make effective use of the queried capability more
broadly rather than special-case ADSP via soc_data.

> Two small things: [...] checkpatch --strict [...] kref_init() [...]

Both taken for v2 -- will fix the alignment and move kref_init() ahead
of the list_add_tail().

Thanks again for the detailed read-through and for running the
mechanical checks.

Anandu
