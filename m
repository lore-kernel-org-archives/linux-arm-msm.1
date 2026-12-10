Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914541;
	b=NPiSOQP2W1IWf9T96quah3EQ6L5fmtSS6N2MhEBZBz2brXq8GR4NZ2fjSQtMxClNndzf
	 A03L4kMiJ3wn91c9AsmNd+GANqoawsEYtDTKW5SVgMQaB74zbzdEQldn/3aWkXPr0DwON
	 Un2KKz08tXjgLWxfVv6MkEaPrqW50L/Oqhl7hgiBRWTZT3BfhYrLQaHKzKUpfUJWh4kSW
	 0DIPjY8FC2U9UitKCqDnRHTH080Sgq3c1r5BS9lRWqE1xjv2rggAwI/kLbll9MbOEDNMt
	 6cLVmVNzZ/sc7LaWn9q117uPR62UfF2OZf+pRz8aesJgGiJ0OXgtpeotwWc2jU/n+Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
	b=1ETOwtP39And2z2CiOHd2x0O7lXuOqNQPRR6E1eoWal59nKmusy1WTZVyrOZOuKzrZ3K
	 AfZZC9ogFpk3Glgzg0jyoLxL74Ic4rOeGj/ZXlWfLFOCnjBBx4VBALaLONKX4wvKSU9Xj
	 NJ+jRPnJ3QOABSI1Gjc+6vgmi5gYhY+8kurY2uLlK42JdcHHyjT9MFvYzf3mC6lne+r86
	 4rd2r1bkm7bM4I3rq57dNII4dEGXJ/7TQ2ycGAvbKmTlTn394PjKk4SKyBKxS6BM0+RyD
	 tdVqChVbmSioA7yYbJVnu9gIdmXSgJ1KtFfXB5J8OviOtpc07rqa48G95MoqoqeCobQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfQtOYjI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JimxrZdQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53572606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53572606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfQtOYjI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JimxrZdQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA6jok2397330
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=; b=hfQtOYjIly0co9KQ
	aq2WCvRjgYkmmMbbYVyx/uSVPW98N3CLqC5VUaV+UcoX9eduFsgloMdq8CgC1x9E
	k3lW48oZUIpEBvHu9JMVAQ51jmpxxOtrTrwkYmwHzEvzoxSgOoqfWqHIi8DDLAbr
	cyqGrmnIrYkaYMfyMYGgMDuAvFXoPrMgI3+stFWErYtgeoI2bYqv9fGY2Zl9DyVs
	Aa66VJbkQX5NzAy/4iY1OzuQa9QkGAgKoWWcsRl6GRczEnrKwcqocYttKm9qU7kO
	Rn1i+cmosO2io3SS9mTZmK2cGl7pVMtcI2qMFx8iZdHaBvxPVgtl32bOJteCkIGZ
	iALMjg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2na813-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:55:39 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso33231911cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914538; cv=none;
        d=google.com; s=arc-20260327;
        b=Zm7+FHPO+vPvAAtz5SathIH9musmlb1dbkVazwsm6Yo1BLyU3okMqxQ+N/Pi2qfGxt
         TXnWfWjsoDtYF4kWYbiVzJaWRrAwxNM+tHvWbGwgnHH/Su3LXpl1kGGBDfRME4g9IxIm
         lIPKPyfdLf6KmY9nG1Tsfewyv9ZjEKPSFv6jsFxF0F3QZDSUiOHwNdNy77ILgfbpBVYk
         GAbWRi4uMehvBgAzPWXca2KhWlMYU+PyXfchgZRO6gFvc9p7xOQL0GLgw26P5ZWNPV8z
         pF/p0enmUWbs8HI4EWswSw95PC9k7xoC27juvIHAtmUxX95dLWf4rJKGKBCQvcTpKhjU
         T+FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
        fh=NqO8UVPbud9mJwRkTmL5ySjzmIW9OJe8RMoioXymhT8=;
        b=Jf6Kn/Y/LicRqDloQtEo5yEyn6LNJY4RH5NSkGIXOTIinyzLdzO0uxQSv9K8aYOU+s
         VYMe2gkTNSbz0Ti8YaYOpvVqeo9PYVtpcUoIofRmrXkS9cVzMm9n09W1m4jA6mIiJ7m1
         b0yR37pahIkdxaifP/0YKeiml45gMjckPjjrCB6vOz2Wi6IKuEtebj+7u/cvhM8AlCMM
         t5CQLf2iNibTxx6KxIUb5fNVeStIJ1XyZXhVzLrC7XGPun+9L+YILQv2TeAzu3C67gED
         iTeexfFTVbLFxfpB0q+dG3f9+d15wcX7BHAezmKlgwJlcPrvtFA6MekFqpJ3xuJvwhVz
         adGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914538; x=1797519338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
        b=JimxrZdQ7QdwHhUF+ftE84tWTOBiaSbSHOB02Hjsq/vOWnEG04nvZ7Y1Cl6zeP7H5w
         E8+jwXGi3auxee2YJ6MuDdC+B+VR56DZVAPgVUj1UOdpliD3WidwcwEF2lMb5QYyn9Zm
         uMcNFv6Iw7O/mN31EZGFxXuN9SSacGbTRfuPcTOCgtzxR9kaVcRuQ0vOC6Whabr2h2tA
         0cTqLzZN48mMfd5E646Hl98Wjpwr2OONnxkWtjEAt24XSxkYKTWyxQI3bgilWXwkaoI4
         WCCS+UZmNFsMSVsRP5bEBXL4gARlTTI5fvudMqEAfSslBZJidGQalDuXmjgPW+A42jxA
         +muA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914538; x=1797519338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
        b=a6jaDO0Xqbpmtmce5W/20P8jptCO19YYQOjz6gFNzviwd5hUQYwXIXDkTEptZeG2EW
         YcD2C+RyHN8KGzVFsuwkXqtnv3jSjujFVnT//jecY4O6eRvkOFLtBNLYX/5/pPaPsih4
         D2tKdh3lf7wiA6lAljcJiGVny4ibrR1QI8RPbS/MilRa6W+Xlg5nGNXWkDfRWz1sAqjz
         494MruDkuuiNEIO67xlhRFufDVXQjskXkM+hSmPYjWd7D6kh4XnpE1IWohRynvp8ha4I
         dTqMo+kBFM2h0gbmRCg/R6jIddQVWdbuKIuiaqkkxBsIxSuT5dvXIyMvZDVhIuxbO5XJ
         j+MQ==
X-Forwarded-Encrypted: i=1; AL+hErEB86sgloQ3r+0W1Wn/wnrSQmSJcV9R4ZF8PoKcmJFH8VA/F4DMn18up6O0z1oI8Pk/eF1hz73aU2kZkwmz@vger.kernel.org
X-Gm-Message-State: APuU4Z+8BRILmPJ537SW5pYmBZta0vzOXT5eqsMSli+a690ZqCPpe4qB
	lysD8MM7notObb5Uuq9oTbZvEYed5e8bmjoXcQ9/qFg19aYqZJJO9t+G7IbTywqAO7xmZ/cMSmV
	HaVSigVQ9d1Z/VYd4mYXP5fk9NAN5b6jvumDad2iX0yxbs08OuMgCHpTFaUV139or67OLPwmy4B
	UZNSfTNewtWvrxCk0iBBB8VaWLMHIVGEZ0CKJUnlAO2FQ=
X-Gm-Gg: AZFdTZfwF7m84ZxJj7bWxVmfJ/AOTid4bOs3LPG7GkHKEV9550cVp/w8f8RWNfv3bwN
	x3k0T7Snx4AGFSDvLG8i8eKw/hdF10Zc6kZ6iIWoHflsk1b1N5eILSM0E+biO0HsZOS8n28pVPo
	Br/LCwj6gIwFiC39OUwUqrXeY+n2ohTHje6PYLiqj91+OJwhvSKBSTDiQ5aii6euF9g2pc+sVrN
	C20oMgJfbrLV8BIcCIMCcefM38sTkzdCBAqvbKH+eob/MY7q7z0el7mJUdyPnYp3e6QIOY+zORQ
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr81588971cf.76.1796914538057;
        Thu, 10 Dec 2026 06:55:38 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id
 d75a77b69052e-55e7daa5d5dmr81588711cf.76.1796914537543; Thu, 10 Dec 2026
 06:55:37 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-11-c271022b4b0d@oss.qualcomm.com> <0d6301cd-8720-4bdc-b83b-2393e425d3c0@oss.qualcomm.com>
In-Reply-To: <0d6301cd-8720-4bdc-b83b-2393e425d3c0@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:55:26 +0100
X-Gm-Features: Aa3M54rquCamezx4pBq6_5XNT9JVU7xR5vtASGGvOO3lN88pugoKLEOeyDCs5o0
Message-ID: <CAFEp6-09TJ5e+Z17gfVPxOg9FX=ER4oq8WjzZCCxmrUrbnPO7A@mail.gmail.com>
Subject: Re: [PATCH v4 11/14] media: qcom: camss: Stamp the buffer the write
 master is filling
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX3/g7NTh9t45N
 LpkEJH8WvX+3rX1AY3ExdEt8HdyYrfSvaVrgkNFATjMvQjvryLMABxLtFrjPlxf6eAm/VPU0Mb1
 xx/Y5O+0n/wOdJ13U0dNC8MN9lkZpYxfKneKK1R5/VVKqiEo3tXkjm5u6u3vGpnGQFKtSuMooDP
 Qx2e7i1qQ1xgZbW2Bqhoh4BON7wUlWgXWmTxwZZ4bhLdTquHoxnVxpgH+okM8qANjqpZnTVpQHC
 CfXCQbMQbC6jAj8ICISEiZsJ08+1U/n6sZZo0G3cTXBPBz3h9j+REOwPoAqibUPE0GxzPvQp96i
 pQ6vfOsD2HavosOrynj+c7j37WyMngFpbsGvpnRIQKx1hKSwr+QBOLQlaZgREdTg5K/BZ6hyhX7
 gsHlWX2euNqBa4T5aaWlVmBX4ohzncWYTeVMVjPOR1T2l2AGrBHlXKOgLqjcoKY9W3aCc3Hfehu
 mEzE9w533vMjBXVLwhw==
X-Proofpoint-ORIG-GUID: WVV-3PIPqUYIYkonzUmWYKGT7bxNkcWb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX/kYnoeJbZ0bL
 zV6pAHMi/Q4qs0Soda6RutCnQgVAJcXpP2Bwj+loMbIOdVQK74N7vPFqawsNGTiREw0lfCJqxzx
 b/wbAAoQ4bDEpL107XmezTmE2ToeBDo=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1abd6b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=JcS6h-fWqrz9WAc4-BoA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: WVV-3PIPqUYIYkonzUmWYKGT7bxNkcWb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On Fri, Dec 4, 2026 at 2:31=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/3/2026 6:53 PM, Loic Poulain wrote:
> > The SOF timestamp is read at buf done and applied to the buffer that
> > just completed, which assumes the frame that last started is the frame
> > being handed back. With two buffers in flight that is one frame out: th=
e
> > buffer completing was started by the previous SOF, not the one whose
> > timestamp is still on record.
> >
> > Describe the buffer from the frame start instead. Ask the write master
> > which address it is filling, match it against the buffers the output
> > holds and stamp that one, leaving vfe_buf_done() to describe only
> > buffers nobody got to, which keeps hardware without an address report
> > working as before. A zero timestamp is the sentinel for that, which vb2
> > guarantees by clearing it on every queue.
> >
> > Buffers are filled in order, so a frame starting into the second slot
> > while the first has never been described means that first frame start
> > never reached us. Say so rather than describing the wrong buffer.
> >
> > Suggested-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com=
>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-vfe.c | 70 +++++++++++++++++++=
+++++---
> >  drivers/media/platform/qcom/camss/camss-vfe.h |  2 +
> >  2 files changed, 66 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index 87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb..0d06728e54456ea56923611=
cf9c19f3a0cacec98 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -473,12 +473,15 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >               goto out_unlock;
> >       }
> >
> > -     if (line->sof) {
> > -             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(&line->=
sof->ts);
> > -             ready_buf->vb.sequence =3D atomic_read(&line->sof->seq);
> > -     } else {
> > -             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> > -             ready_buf->vb.sequence =3D output->sequence++;
> > +     /* Tag TS/seq info now if not already done */
> > +     if (!ready_buf->vb.vb2_buf.timestamp) {
> > +             if (line->sof) {
> > +                     ready_buf->vb.vb2_buf.timestamp =3D atomic64_read=
(&line->sof->ts);
> > +                     ready_buf->vb.sequence =3D atomic_read(&line->sof=
->seq);
> > +             } else {
> > +                     ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns(=
);
> > +                     ready_buf->vb.sequence =3D output->sequence++;
> > +             }
> >       }
> >
> >       index =3D 0;
> > @@ -509,6 +512,55 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       spin_unlock_irqrestore(&vfe->output_lock, flags);
> >  }
> >
> > +/* Retrieve the buffer starting at a given address. */
> > +static struct camss_buffer *vfe_wm_curr_buf(struct vfe_device *vfe,
> > +                                         struct vfe_output *output, u3=
2 addr)
> > +{
> > +     lockdep_assert_held(&vfe->output_lock);
> > +
> > +     for (unsigned int i =3D 0; i < ARRAY_SIZE(output->buf); i++)
> > +             if (output->buf[i] && output->buf[i]->addr[0] =3D=3D addr=
)
> > +                     return output->buf[i];
> > +
> > +     return NULL;
> > +}
> > +
> > +/* On SOF, associate the current buffer with the seq number and timest=
amp. */
> > +static void vfe_sof_notify(void *priv)
> > +{
> > +     struct vfe_line *line =3D priv;
> > +     struct vfe_output *output =3D &line->output;
> > +     struct vfe_device *vfe =3D to_vfe(line);
> > +     struct camss_buffer *buf;
> > +     u32 addr;
> > +
> > +     guard(spinlock_irqsave)(&vfe->output_lock);
>
> Nice. But i think we should have constant usage of the spinlock/mutex api=
's
> It will be nice to modernize the whole code and use RAII patterns for all=
ocation
> and locking... But as of today adding it just here i am little bit agains=
t.

It saves me a bunch of special handling or goto for early return, I
would like to keep it, but I agree that then we may want to align the
whole code. I will be happy to follow-up on this.

>
> > +
> > +     if (output->state !=3D VFE_OUTPUT_ON)
> > +             return;
> > +
> > +     addr =3D vfe->res->hw_ops->vfe_wm_curr_addr(vfe, output->wm_idx[0=
]);
> > +     if (!addr)
> > +             return;
> > +
> > +     buf =3D vfe_wm_curr_buf(vfe, output, addr);
> > +     if (!buf) {
> > +             dev_warn_ratelimited(vfe->camss->dev,
> > +                                  "VFE:%d line:%d SOF while no buffer =
ready at 0x%x\n",
> > +                                  vfe->id, line->id, addr);
> > +             return;
> > +     }
> > +
> > +     /* Buffers are filled in order */
> > +     if (buf =3D=3D output->buf[1] && output->buf[0] &&
> > +         !output->buf[0]->vb.vb2_buf.timestamp)
> > +             dev_warn_ratelimited(vfe->camss->dev, "VFE:%d line:%d mis=
sed SOF\n",
> > +                                  vfe->id, line->id);
>
> This is interesting. But if this is the case most probably the buf done w=
as also missed,
> do you think we should add code to make buf_done on stalled buffers? Note=
 that Atanas
> is hitting this stability error with his tests once or twice when system =
fully loaded.
> And in ife pixel path implementation if this is detected we are returning=
 the done
> buffers to userspace (most probably they are not corrupted just that we h=
ave missed
> to serve the irq on time).
>
> Atanas has some local patch which can be posted later if you think it sho=
uld not
> be part of this series.

Let's go with the Atanas solution as follow-up improvement, I tried to
reproduce this with a huge stress load on cpu/memory, and though I
observe missed frames, I never saw this ordering issue.

>
> > +
> > +     buf->vb.vb2_buf.timestamp =3D atomic64_read(&line->sof->ts);
> > +     buf->vb.sequence =3D atomic_read(&line->sof->seq);
> > +}
> > +
> >  int vfe_enable_output_v2(struct vfe_line *line)
> >  {
> >       struct vfe_device *vfe =3D to_vfe(line);
> > @@ -569,6 +621,9 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >                       ops->reg_update(vfe, line->id);
> >       }
> >
> > +     if (line->sof && ops->vfe_wm_curr_addr)
> > +             csid_set_sof_notify(line->sof, vfe_sof_notify, line);
> > +
> >       spin_unlock_irqrestore(&vfe->output_lock, flags);
> >
> >       return 0;
> > @@ -849,6 +904,9 @@ int vfe_disable(struct vfe_line *line)
> >       struct vfe_device *vfe =3D to_vfe(line);
> >       int ret =3D 0;
> >
> > +     if (line->sof)
> > +             csid_set_sof_notify(line->sof, NULL, NULL);
>
> Why we are doing this here can we get some explanation?

This is not strictly necessary TBH and was here only to balance the
csid_set_sof_notify in enable_output, I will drop it.

>
> > +
> >       vfe_disable_output(line);
> >
> >       vfe_put_output(line);
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index b0921e348f2c73a5533c196400c70da187be2cee..ca2d47219545ea91b1bbf1a=
616bb0b4b36b507d6 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -122,6 +122,8 @@ struct vfe_hw_ops {
> >                            struct vfe_line *line);
> >       void (*vfe_wm_stop)(struct vfe_device *vfe, u8 wm);
> >       void (*vfe_buf_done)(struct vfe_device *vfe, int port_id);
> > +     /* Address of the frame the write master is filling, 0 if unsuppo=
rted */
> > +     u32 (*vfe_wm_curr_addr)(struct vfe_device *vfe, u8 wm);
> >       void (*vfe_wm_update)(struct vfe_device *vfe, u8 wm, u32 addr,
> >                             struct vfe_line *line);
> >  };
> >
>
> ~Gjorgji
>
