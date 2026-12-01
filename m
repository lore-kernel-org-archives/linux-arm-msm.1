Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136079;
	b=F09FdpWBoed0W5u0uvcTIKjbbtAY+sCP48eTNgdc4mCYLAAw4r0A+D1keFvauux8GTrw
	 3zgTr36ZH9d1ZuFkb81OycRuFMEo6OkWevAsFkvCcxKbhPg/FJ/RtdJf/B8uaUgdO7C45
	 cwUc5qMxfV8Aa4HR7U97zKYm49P9bRiI+QE7KZxg+CDWACVJJE+IDnqW4HSJaN7H8LGli
	 yiYEsY7C9sB6tCi1o4jfL8qLkfRz2Z+qeKhDlvtsojtFH1Yob3/py9l83YZJvV/0fKldf
	 yN3U8OJX7ZA9BN7Y9rQ0qIbPXyqA0a6bY3D0r2YhTzsCiujw1IyFaOhb/c+gMw4YkbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136079;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
	b=R49T9bpqCY9dgbkAa17vpPspGn2egCC1kHgK0jYAp7Mi7merGI8BmIkYvSMVQy/Uh8pB
	 HRsLVRifkzTW3Q5xN9fbw2Z/3R8pxZxnz9r2uJsT+wI7Pu0fTUSg0n/dr4GmFtkUwhP2T
	 BPvYb6G6vLeRmQ8rK98nx1cymbWuqRwWesPC7+enFaCVvW210uDrcqMmH7eB8SAchT5D8
	 cLE9rr6Sl4spz+Kpxj176298UgtaigrgTKJ/b0o40BSISvRJg0OK2Q8TDyQAd08oKPQoW
	 dqsHOVvCBZ51653uJK4S9Gx78Zj0aRYDHbiA/vXGUeD8CpJLZy8lN3cxk8vffWox3lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATYGrrvv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6Ku7bVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3E4606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATYGrrvv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6Ku7bVa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1OSp2654796
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:41:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=; b=ATYGrrvvpBzf4coU
	sIDd+1uZWeaESShxgVenyzimWsZfLumL1gFAuk8osXkEh6U0r+8iZ+sguiPHk2Z6
	vzRuxSzk7tbXkOIXs5IktGMYlsoah2jKcOP/t32wKmZvSpWPdy6/OEuRctaqo8qa
	rMg4aI3E6QFLHFxhSOWM0ujjM1MjToCxHHw4VJ/o+cOhJEqP5Jn99J18Brktas3m
	6CUEH/uZjvcmlvyvGhLAsKkj7uBNfQSENG2Z16ONu6f2Ga5jswldzCConQJXW4iq
	vp1B1myxyaCTHcVfmfIrKBz6WM4WEIlUcY2g8cLWa98MuZYolzlmJdaKgt9okvwN
	w94V7g==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62tga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:41:18 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cbf700ddccso8596699b6e.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:41:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136078; cv=none;
        d=google.com; s=arc-20260327;
        b=LlA5lh3UXIna7wrFCiRJfTcaZjKI8cVRINMV4dLKL3twfLYXmQJIjmsXYUG402VHj/
         GylFtiutkRHPKB7ztsxqn+/yjLszz0BlCUqy748wdsIJpCn9U3S79Kx8OF2pAPbuBwsS
         gN/deVZw0kK5P9e/qk7WCNOA7RGzUrHS5VHo0AgWaQkWstp3k7jZfn8PiuVJXVAhtuKc
         NugrPwR2AQy5faAOLbpW+lLN0xrfKf3L3qXLtHySxQQ7GNK4odrZFWdqd6Oo/SflkJPw
         15izw+bLfBxg4R1rFtFtPnq/BX6biGGMXiio5WT9xxnDnNtCYUj/ZGMtDwX4GNAl9b+E
         ZTGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        fh=jx+rqxFrBg0l7ITbd0XXcsRVumuWCdYpW42TwLrrkig=;
        b=sRev3ySlOPK2HdRG7wiICekD2gGUnMOKXxGpDYMnFU1isAUemppG0myOV1PDAh/L2v
         Pt+Zvbf+PBP1sJLl9UQTf3YTIkmbso5HYDOWmbx0wS691+F//r9lCHNg3XkbE+BpJMDn
         XDEYMmvEZppq1JeBycgs/3LzirqmmNcNEmeohpapd2PKLKFi8vboX8+/SqWEFkqZoX9W
         HrLH/sViEeyD+BFyb3NxKWt/IuGclgrQexTVFgA9QA8072y5xj5zsuPgeV/OB7Uuce5v
         I7mJV0Za38T6923ju1riujdHmZMZZVSZ+RUUST+amI8HvsRWJHHwV5RSMcK9K3ZkuTri
         jhbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136078; x=1796740878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        b=O6Ku7bVaRHtsoinj2uFyecICHltilmkEdmnPShD0qFXXQIN/6DfVGffMFRwy9dqUeo
         O9iuC6vuuG637zMhWQjBb8UMTFfr1H7n6VZ6YsQgt2PG81jGTCoWvsFmWuL5OzVSCeQt
         Cn138LWk9VYNKAdjcPw2z+IIM0jvj6b4B1PFoxUzzJHaO1W2Xye0lUy5JuVu7iXL6Zqa
         B2kAeGZJH0m36YqtA5JXIgh2LZPX19KWn7Z9UdK/H20Tdi2/e9S9H4vsSh1H7Z6g/XaX
         MSTmtKAHa6qG3Qkp6HbKvYt4cBlWlXlUZ+DkOcUEoVohEshX+wXTBl8RN/0dAex2EDIF
         iFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136078; x=1796740878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        b=pIQnNxoCVKZPzzXxXmqzY/RDKJjiaxaXlLkBrk2RpR86s0aEjgn+UPRMgr0T62BVaO
         js/i48gmtmIgDicl2HX89Zi8/sGR/VvnOuO2udCxWBmahfbhtZSxzOq5yQiy7nDp1V46
         ERxe4lD35h7XyNqYY/yBBraFY2kXUSJt+AtlpPXAUBtXgDU8oe1i35MJnnFHi4t2o8oy
         FWslJ3tOPWbc/GvTTrU7psuT7AsFRJgYBVGw+I3Kj+lAoVMMfJkSNBrgeyUuWepW3m3z
         MEwypNkQNWuWNS7laLwGCs36+1V4O8rIardl6bv/2cJOBcr8gOeNtZUZd0TmArQ2euff
         qDxg==
X-Forwarded-Encrypted: i=1; AL+hErHsVrjVdkJLfugTn7n2Y2OZxZuufvGseJRDmBXfc2CT8Rlo6/2RwvRc9mfIJ99qygZE5NWDoWqyKuK7pDZO@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pj1xdKA9CmkDSejyY9k2jQLEHmDMKQSZCGJFBhElajnstnd59
	wlx55kNtk9KEldnfuE3VUztFPEdle/E2TG7CajKVARk8CMbJfVTvJd7ET5Hlks29hqabrqLy/Pn
	ZbxLPvQFYJDXZNUHHKeOTj5AoXtD/HZF8MHspW7JQaUpfFEQt1GGneF2ztdHNvIYN8/pShRJCu2
	3+03W3I2qnFrVgN0Y7rEthXGBzyuwmx7CL41BssUD8SC8=
X-Gm-Gg: AZFdTZeCJwzRp0hHElUULObpVN6CBZWd2yfRJL9hAH0y1rBuswmrESPfPG9GlNhiFyy
	aVTAuy5xKXMO5IYMviZxllM7W1jckoPBzRvlzRluUzZiL6wiyVS0CtcyGvT2eg0jKaPdDtC9wRg
	BdKctgV92Yvtieoo7ph0vjkILQIdGMXEGqczP9EEtwY1gxC0+ej+rBKirrPUjiq8QctJ4yD+XR0
	wC49PFs3opYr4bKbgAnllaYuKg7n+0Xmc9xKlV69m20/S7cYpO5Wvv+2honv8I75rruJ/Os1wM=
X-Received: by 2002:a05:6808:19a8:b0:56a:716f:e239 with SMTP id 5614622812f47-57a0a10c7c8mr38267282b6e.12.1796136077663;
        Tue, 01 Dec 2026 06:41:17 -0800 (PST)
X-Received: by 2002:a05:6808:19a8:b0:56a:716f:e239 with SMTP id
 5614622812f47-57a0a10c7c8mr38267266b6e.12.1796136077233; Tue, 01 Dec 2026
 06:41:17 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com> <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
In-Reply-To: <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:41:04 +0100
X-Gm-Features: Aa3M54rG77FoYU5y1n3Jms9UV85iR-q-nmPGMtO09rU5yhjpGlBO5IWCA0LQeUc
Message-ID: <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com>
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of frame
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXw9v5ijNNfsT/
 E1OwQmPSUlfB/oOo8wQAX2FYNS55/yrsQCf37zcDI1io260ji78n8e0jGxcPJTLUquYFT+7Y4LS
 dJAJhb2d5bqSSCCcCGngJve1cvGdoR4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX0/dFGFS8+R48
 9DJzYiAZTu+8jSbobE+rA57fQ+v+pmmMLGQc1eWTtE4wAk0MtomumgWDDevHAbPPdaNsSgZX0ET
 bViAONzw8w2G3KTAR5t8kENJIP8qNTncDKXeKubwR1P9xLEm+BE7oKhoqYyu972+2OQHxkJTgaQ
 35B+fjBzlVTacOsS+bAP4Q1C1ZLuPbf8PGfKUphIhI/pdAZfra01n2KriRCHrLbgEbuz9zdcNYd
 W6Rf6XnpA/xmT3AW5NdwyKsgVnHJUI4upbGCvYK5/FpNxDmqZ7DIPHBZxetKKBXthjSRwJW96s6
 8LhGlN6TQ4CaI+WkTGXX4ikw59vM6fBWbUAoNWbypn/qGbvSc0TVXiK1wC2gWNpRqIX7wAeyCUK
 9V5alrxrhXBLpg8CKGGAubtNwYIS4NG/d+vsmYJiRJZjhHGtJqYmtZC9PzriUKH2+bx2c9nB7os
 N/ZXPdEBDlHS5UFC7Gw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0edc8e cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=61eosLWR6pIHzJddI_8A:9
 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: wx3d3w-5Wbvw_Kj8v-QWnJY8vTKKRPVB
X-Proofpoint-GUID: wx3d3w-5Wbvw_Kj8v-QWnJY8vTKKRPVB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On Tue, Dec 1, 2026 at 12:53=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> > Buffers are stamped from the write master done interrupt, once the fram=
e
> > has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> > the time the first data byte was captured. Use the SOF time the CSID
> > already computes instead, handed to the VFE the same way as the SOF
> > sequence number. Hardware without SOF tracking keeps using the buf done
> > time.
> >
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
> >  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
> >  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
> >  3 files changed, 12 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driver=
s/media/platform/qcom/camss/camss-vfe-17x.c
> > index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e739e=
daa82221c18203f74 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe,=
 u8 wm)
> >       struct vfe_output *output;
> >       unsigned long flags;
> >       u32 index;
> > -     u64 ts =3D ktime_get_ns();
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *vfe=
, u8 wm)
> >               goto out_unlock;
> >       }
> >
> > -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> > +     if (line->sof_ts)
> > +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line->s=
of_ts);
> > +     else
> > +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
>
> I am not sure that this correct thing to do. WM done can be received
> after the next SOF in pixel path. I think that i have commented this for =
the sof_seq as well.
> The proper way is during SOF or RUP or EPOC to check what is the current =
active
> buffer (which is filled) and fill the sequence and timestamp there.

Probably yes, The assumption here is that, under normal operation,
WM_DONE is received before the next SOF, so the SOF timestamp stored
by CSID still corresponds to the frame being completed. If that
assumption does not hold, then we likely have a more fundamental
scheduling or throughput issue.

That said, I agree that explicitly associating the timestamp with the
active buffer would be more robust and would avoid relying on this
timing assumption.

Now, the question is to find a reliable way to identify the currently
active/filling buffer from these events (SOF).

For example in the sequence you describe we have:
SOF0 SOF1 WM_DONE SOF2 WM_DONE SOF3...

When processing SOF1, which buffer should be associated with that
timestamp? Is SOF1 received because frame/buffer 0 was dropped, or
because it already corresponds to buffer 1?

We would need a reliable way to determine which future WM_DONE event
should be associated with a given SOF event before we can safely move
the timestamping logic there. Otherwise, we may simply be moving the
same ambiguity from WM_DONE to SOF.

Regards,
Loic


>
> ~Gjorgji
>
>
> > +
> >       if (line->sof_seq)
> >               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >       else
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12fbd=
024e0600d70f8355d 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       struct vfe_output *output;
> >       unsigned long flags;
> >       u32 index;
> > -     u64 ts =3D ktime_get_ns();
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >               goto out_unlock;
> >       }
> >
> > -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> > +     if (line->sof_ts)
> > +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line->s=
of_ts);
> > +     else
> > +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> > +
> >       if (line->sof_seq)
> >               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >       else
> > @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >
> >       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_S=
INK]);
> >       line->sof_seq =3D csid_get_sof_seq(csid_pad);
> > +     line->sof_ts =3D csid_get_sof_ts(csid_pad);
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a9a=
3c45233ac937eecae 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -95,6 +95,7 @@ struct vfe_line {
> >       const struct camss_format_info *formats;
> >       unsigned int nformats;
> >       atomic_t *sof_seq;
> > +     atomic64_t *sof_ts;
> >  };
> >
> >  struct vfe_device;
> >
>
