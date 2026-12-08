Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736067;
	b=25sR+ut0HzWjenJa/JvDTN0yDO0nLCzygsiN9Zy1CWXg/TBA/d+XlcPgerKiRRcyCPpO
	 UBIK7ZTd5Q3wq5oSkvtyOt8dg9xjhgaNE488K+MriQCuyC8+xxVxKk+5DL2fgLVsQam8F
	 Bk2fQcGQmqZ19S4fr+QN7by1UkINXRtxEN+Lpc620KFXY0UyzZvN2ZPrpTrr+5CV6BM8P
	 XwIMiJ+QSXfnrJ7S5ZX6fg0WA+Md4ZqNt+d0Lm5+nGIRc+sKTOStqjI6VKeX5YvWTLKPk
	 Jxsqtm+5xOMMsPw4B0NRYOIfXBEfkYstpqycbHg5LKnv5JJAn3so5gGBnTFhngzN/KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
	b=qDIKB22lZMUEUecK+WDYrun3q3OdZcLmlSQOXdHenwGV62gQ72HLj/MuT8iveL21Js5L
	 0ovuGa1sWBkoLergnIKAcsdEN3XfDDRrcxk7oQ5sD/AZbAO2+gjzZZe93xCuByd9Gx2Zy
	 9tsGtIg+CQVqqs8is8Kta/rYzHVRQ6UQjGUFOQnaXOqKBS0A7p67zM0iw8oyESoJgRUTb
	 Bh+KgLTsyLC/93xYxgM0o0BLFpA2wpcuWPeMF6jQehJrPpRwcgiJqwlMyJrHh6n07RtSn
	 ZCWE3RvH+t6MH+PA15iOoM5gCfZSALSAzc5rvBMAeNIEKvQ9deqtrm4GYKNdAqNTuDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D16VwfNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48682606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48682606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D16VwfNm
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67be1e468a8so2850206d50.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:21:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736066; cv=none;
        d=google.com; s=arc-20260327;
        b=KThrAVAVliQ2kJuibfl1MvNrhymiGMStaZW/gC1qmKnC79E5PGQwGus9xmnGex4gju
         6YOEQtZcmtlzYcuTA0jR5zuhmZlT+7Zy3Pbnfge2nQId5a7tecWZgbb4n0Kzh5kktzia
         9hw1RmJlkPkv3U78pMVwZXyB39Qp+n13UEoYR895kRgHyxO/YVzit3id0GnmbHiyM2Gp
         Pqh8eAy3Yg457hEKOv88E+KTTnQD/Cb+sQXo3z/lOlxLBa/1HHiWs2VdooDTvIZXwTVX
         v8+HhrwpCEBlqtN2qXIBLTrRjrjhgWGKk2jCRrAYfmE0kHqjLzqqquWffNfvoNzMIAda
         KnDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
        fh=cV9vAaCZf1tMas9vYY+lR2uGo/O8oFgDwBEeuSWfP1s=;
        b=MCmoltUvtejwpDocZI3YTWza79GH494f2gMMA9jBznLdBOS3XhuDhbkPiu5q4Qm1p7
         rJbf4aX3a0uSGc0xe1SIuhIjU99RrUuV6bXeud4q4dNEZ+3KRf3wR8QY6fCvTjbkjw2V
         0y8NRH9pTJRc7Ytt+mMc+YmRUrmOzvGxMIQHZ1onS//29EEOCO9jIVMvItrlTF4aP5Vw
         tSFuhRCT9K/siaDBXDYgBdCuM1tfSD40xADiTOq7pMwyKfL/BP6rK9ybesAukrXPUiyw
         s7AKzKnWl618Xso1jw+373XOHg9/1TPhF8RQ7/2Dz5PxSkuw7TdP1sBFg9el+LupoQlk
         Hviw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736066; x=1797340866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
        b=D16VwfNm0kt1WfKnhYPlwtnkGM+S3iajJa4izeMZG8g+8zEA5hE9XH/UZXKCi2IDqW
         c6khySkkjHqdX67PT8gCchmwahESP/yhgCIMGvLohywrFNTz/P5ASIkQ7bXg56IvcZ8d
         GU/zEwYuW3BvPc2K2x3WVb79IsEBeD0eqwa2CS47qrx81+dlF9arbNaMzHdbHqID+r9v
         KTCuApPs032Pj8xzWQVc6pe/H8Wy9/sEC+Erptn5hMyKemOk4bPzYBs4GuVQH8RpM2qx
         TDfLjOAJAeC8qiRtApficzjrJ+K6FmHW4wql59R3Ry39leXhrDEcEisve7ucrTg8tKgN
         w3sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736066; x=1797340866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
        b=JIVuCHRi0hCJuaEywedmBpUwsLP1bBS1PFGlp6RI5LdUkT9ibA2YZnlO3/Fwe8JNQI
         4WTYZtv8q6pAT3QK8T5UF9rnd1ft7GoJPsE63Lxgo9/yKd3OXJKAXL0vnEShTocD9024
         7zv3CxTPXfO25ut4ACb1JyDl+6JDwm7uDEl0ZoUg/wBldt+OrXfFRQCBE9DF6zgOHk8s
         JqhZd96osl6kyc0jLWWKO83NDprVIqeAflNrJ272c81H6fsKqhAvkFDRBloPdmBViNWl
         LatCIMkFGQXNCyizbMwwDWcwxcKUrcWmN8SHzmPAxmNwbXBDKjn+SwKklEO807VcRC4b
         awZA==
X-Forwarded-Encrypted: i=1; AL+hErE1Jyz9ePvPe9/HfTUNN/zoWsP1eQlVWrM9Qkl0oG85+LJcxu8mGp00/cW9OtIyvEq5/mpcYI24labw1AHz@vger.kernel.org
X-Gm-Message-State: AB4q+uFP4o5OpsIstTxblVPFeusxamu/O/2rIBBcetjBcCsMKAsww9HR
	nppplJUFQHtOFbQBsjJL+KxPm0jn/yy2GnZaeWjpUXkvPio6YOymVfSfomzDn7I16KrKqeFoBog
	YDHQs4V7adxQdfvOUqwWdFFl+6J+ZGgI=
X-Gm-Gg: AZFdTZfXnZ9cabMFFO4ufuqXcOxsKeIO0oQ0z5A/GcthlVYIOfdkvgclmw8r5tUbsWn
	EtTB/2K6/hLsBAoIC1nmHE0/vLJLwaMlKQYyDB3p8++dJJLyRimR5RDWnI2AwQ9Uk0hZvGGkUZA
	oSg9JBv5ZtFbVvxD+6BkwAvE8GYRy8ASm3OeAsYLVhLGEuOUejtYl1CeW0kjNyLjaShfdIG/jjO
	FkUporBtAaBN02QyqMJOsAr8VCJpzxllfhrINimmAXz9UBCJ30+lQHLKEahvs7oJfehVdFt6sW+
	0YLQyx0Kg8vfsLGEKhmH9VFuc3zwrXCHQvrP3t0AyzJr9mYr9TxTFrpjwCYA8GRAnnQq3aab3lm
	ZvOTbkFzSjLUP2IdgCAHWXDlS/6PiQhe31/U8EWVNPXC7qZcWZMzJ834kPwd6/VzJtbjZ8LMkuT
	MN2E76rRO1HJw1qfCns+0kEx+l65gMMY1b0cqNPFP0CUesDg8UJgApPbSnEeUEgHmpBXnG5dB9
X-Received: by 2002:a53:ac96:0:b0:67e:9f8e:34d0 with SMTP id
 956f58d0204a3-67f6ecadbc3mr6167656d50.66.1796736066166; Tue, 08 Dec 2026
 05:21:06 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126105722.188103-1-robimarko@gmail.com> <20261126105722.188103-2-robimarko@gmail.com>
 <axc2glhEoYMZeJUf@zenbook>
In-Reply-To: <axc2glhEoYMZeJUf@zenbook>
From: Robert Marko <robimarko@gmail.com>
Date: Tue, 8 Dec 2026 14:20:54 +0100
X-Gm-Features: Aa3M54qU0VwqggDd8-k6grH9NmimIZohzcDwHDg3DnprQANxcqhtt8foHkEl0q4
Message-ID: <CAOX2RU4ee35sYnh2Xts67w-8RDxu+dRpbqvyWp8O1tFCKSYSBg@mail.gmail.com>
Subject: Re: [PATCH 2/3] soc: qcom: smp2p: kick WCSS after restart when requested
To: Bjorn Andersson <andersson@kernel.org>
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, agross@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Ziyang Huang <hzyitc@outlook.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 23:46, Bjorn Andersson <andersson@kernel.org> wrote:
>
> On Thu, Nov 26, 2026 at 11:56:51AM +0100, Robert Marko wrote:
> > From: Ziyang Huang <hzyitc@outlook.com>
> >
> > IPQ8074 and IPQ6018 WCSS need another outbound kick after a remoteproc
> > restart. On IPQ8074, ath11k starts WCSS, stops it for coldboot
> > calibration, and then starts it again. The first start succeeds, but
> > the second times out waiting for the SMP2P ready indication.
> >
> > The first start gets an outbound kick from qcom_smp2p_probe(). The
> > SMP2P driver remains bound across the restart, so this kick is not
> > repeated. WCSS waits for another kick before raising its inbound
> > slave-kernel ready bit.
> >
> > When the SSR ACK feature is negotiated, qcom_smp2p_check_ssr()
> > resets last_value to zero before inbound entries are processed. If
> > slave-kernel is also zero, qcom_smp2p_notify_in() sees no change and
> > skips it. Kick the peer before the unchanged-value check when an
> > inbound entry is zero.
> >
> > Limit this behavior to WCSS links with qcom,wcss-restart-kick. Other
> > SMP2P links do not need a kick for a zero inbound value.
> >
> > Signed-off-by: Ziyang Huang <hzyitc@outlook.com>
> > Co-developed-by: Robert Marko <robimarko@gmail.com>
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
> >  drivers/soc/qcom/smp2p.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/drivers/soc/qcom/smp2p.c b/drivers/soc/qcom/smp2p.c
> > index cf06a49149be..bf11b7d450a4 100644
> > --- a/drivers/soc/qcom/smp2p.c
> > +++ b/drivers/soc/qcom/smp2p.c
> > @@ -128,6 +128,7 @@ struct smp2p_entry {
> >   * @ssr_ack_enabled: SMP2P_FEATURE_SSR_ACK feature is supported and was enabled
> >   * @ssr_ack: current cached state of the local ack bit
> >   * @negotiation_done: whether negotiating finished
> > + * @wcss_restart_kick: kick WCSS when an inbound entry returns to zero
> >   * @local_pid:       processor id of the inbound edge
> >   * @remote_pid:      processor id of the outbound edge
> >   * @ipc_regmap:      regmap for the outbound ipc
> > @@ -151,6 +152,7 @@ struct qcom_smp2p {
> >       bool ssr_ack_enabled;
> >       bool ssr_ack;
> >       bool negotiation_done;
> > +     bool wcss_restart_kick;
> >
> >       unsigned local_pid;
> >       unsigned remote_pid;
> > @@ -341,6 +343,10 @@ static void qcom_smp2p_notify_in(struct qcom_smp2p *smp2p)
> >
> >               trace_smp2p_notify_in(entry, status, val);
> >
> > +             /* Some WCSS firmware needs a kick after restarting. */
> > +             if (smp2p->wcss_restart_kick && val == 0)
> > +                     qcom_smp2p_kick(smp2p);
>
> Won't this kick the remote every time we find an entry with all 0s? Not
> only after a restart?
Yes, the posted check can send a kick on every inbound notification
where an entry is already zero.

>
>
> I did merge another patch a few days back improving the restart flow,
> please take a look to see if this is still needed.

Sadly, after testing, it does not help.

The first WCSS start succeeds. During the second start, the host
receives an SMP2P interrupt and sees slave-kernel change from 0x2 to
0x0.
SSR ACK is enabled, but the inbound flags and cached ACK both remain zero.
SMP2P therefore sends no restart ACK kick, and WCSS times out waiting for ready.

>
> > +
> >               /* No changes of this entry? */
> >               if (!status)
> >                       continue;
> > @@ -681,6 +687,8 @@ static int qcom_smp2p_probe(struct platform_device *pdev)
> >               return -ENOMEM;
> >
> >       smp2p->dev = &pdev->dev;
> > +     smp2p->wcss_restart_kick =
> > +             of_property_read_bool(pdev->dev.of_node, "qcom,wcss-restart-kick");
>
> I'd like to understand if this really is a IPQ-specific thing, or it
> just manifest itself on IPQ. I'd prefer to avoid the added
> condition/complexity if we can...

So far this has been reproduced on IPQ8074 and IPQ6018, I dont know if
others have the same behaviour.

I tested a narrower trigger on IPQ8074 that sends one kick when the
WCSS slave-kernel ready bit falls.
During the second start, slave-kernel changed from 0x2 to 0x0.
The host sent one kick, and the ready bit rose again about 14 ms later.
The second start completed and ath11k registered both WLAN interfaces.

I would also like to fix this in a generic way without more quirks.

Regards,
Robert

>
> Regards,
> Bjorn
>
> >       INIT_LIST_HEAD(&smp2p->inbound);
> >       INIT_LIST_HEAD(&smp2p->outbound);
> >
> > --
> > 2.56.1
> >
