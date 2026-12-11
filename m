Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010784;
	b=UOB/kOAh2KCUnlqRRA7PhW7xSLTRy0t/CFlHZKbCOdlYAXqGoQnQ42uWaBoo/FIc7O/d
	 NeFhHmXXRROmpzdQTzZZPiHryBnaJKSIgPut9rFdvVck0Bge2dRUhRPkNkXhdhYJlV9h/
	 UGvboZULEAoc5RWoJu4DMonKfje1/Ebw8D2alITuzaLjrkn5Rb/1EYj3n9NojvUMRbv8j
	 FxUPXvkWsA7k20XLlAdd5ZF+WMkN2Cdg7885r3/AbIcyRLVCpLeyLZlWGTanIE/y4rumU
	 Rj9lYGbE7ooK4QWg0Fz4q3ZE+58/UQuaI1/nSTbZ37afr0i6YuiDv6aP8VbKcmYBDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k8onISZRRyEqYZveCF4BLp4x8fIP7Me9+Pbxtk+Ts0w=;
	b=zu5ST6AQJtY2nIPCnHCeJ1SNltmh52a2Kh81nP/vfvjzXAuJsUeetdC91IvyIZo5Ynbk
	 Oqn8RX9yFWjbnyudaboynliMjD+C8xDrSHrYMENPcNbHBFAXkKAyY8Y2dtoCoDQOmU2ZW
	 OfDUCEAMZ09gaJbwaoI/G+yQgkP46tjXpOXMHl9oMnF+1CF6uO2MVggun71TwRFQv3wIb
	 JJdKCaiN4UTwG1UdF6qusmxc/dzfl45xrjGi7vP2lcTKiCnCYDbpHxCxAwi3RIw0+laR6
	 yPfIjOpwlj9Q/SkFc+q2l2IUxaiUho91iSqsl7PuTEMj9+MMVZRnr/LRYkzMhm3Yhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTN7Oc6H;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C824606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C824606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTN7Oc6H
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so369154eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010783; x=1797615583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8onISZRRyEqYZveCF4BLp4x8fIP7Me9+Pbxtk+Ts0w=;
        b=zTN7Oc6H6MjyIqSPauKC2Q3PSd+VTjgnsrqKszK8o/yqn17inR/cUZCdVFCRnxqjmq
         Aw5VawWZLaAOkqIhi3l82qpB1jJt14h9pG2gGxKcFvZZtoow7PZz7HSpBqypneUcATeN
         EYzXUpdWVPRjZ0acg/xh+S6Tkfugzriv2eVRAxysvk1V5nKX+W1wso/UqSEhonIs18KB
         XQQ7xCSSIBHTS3Pb2Q2lbV8nmS67pYMyUI4VTGczebMXVHxoym6fUYcFlTCB5HzAl3kb
         +02JbqQqTvyhn3CPJm7RJlyf/ju/HB32srb9lfav4bGB2ZKf5mghPmAJeYmIy1jLPsQ3
         qxVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010783; x=1797615583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k8onISZRRyEqYZveCF4BLp4x8fIP7Me9+Pbxtk+Ts0w=;
        b=gcXvovAe10QxKbkDA0zD6ZvK7S3x8xS3p/U17am15e835UGAv8yee4Q0VeLxkXsfeM
         uIi15Hel1GeroM1Et/tCoMlLx8HuHBEE0jccqj5e4X+5JzrKLPbg4+Q5RxN0soD7lRBw
         7VYKpQte02PqZ42nyFK+ODDjaV2AmClKWhl4Nq7fDB7icZAo0cayjJMHzzWmOAbtmLVq
         T0iJmUJg+n74YFkkuka+LglnPoahX3RXbkkezneBmfny6XKpsJFtAhrlCVVXbGreKDNp
         V2FiEftACKTNWD3NH9zQf7QaQ8zIgMgcnctTH4Czsyh9utCpX4zjwtGffoGEffMhaU4+
         JOfA==
X-Forwarded-Encrypted: i=1; AL+hErFJAbt9tZzuDbtqIvPWgyX8p9aX5R4PXsmoswh0x6OdLdj2tzFapHCfWY41bX93hILNaBLljqh2iysAUxKk@vger.kernel.org
X-Gm-Message-State: AB4q+uHtDcCHnaZi6RuPFPxWsdKfMRLaoW162eebuCZwa1EXk9ktgZWw
	kdCf6UfKap8LHrAfwk6oWhSixsEzuGWH5iPcoHEhNnaX0dLm6zX5fl8=
X-Gm-Gg: AZFdTZfvMN6JCL8LWiElbJriBC6wUvK1mkzljPnzTG89YeLNoxWamTHLsCxeBrHpCV4
	QpNjuoEVFRGVc0P+wwxN58GzsNNbQ1UTZEx2f4o9LDkd5ZLjznxINvQsYF361CHaYUOceqMB+cv
	qJjeIb6gTSrGkAynsH9BdKvy+rDbH2wf6pq5RAGKHpo6FMbgaNu81HwgnvH72o3ZXubxKSH/gSH
	vXfNBPkzDNUpqWjp1467Jf/7+BkcWKVKwpsVIe6wyU9deN0yJCqmvdysswBqIYu0GCdJ7dMXPM6
	y4cRfDaumZyBTLMP7VXjY4k2V3KZvNClVPFt5x5vj8fa3wiRFQ0c3dsMJls/YKj4u/HhjjbSqDq
	SlWGSk7hosKrLUfff43lyd+F+7FZLrDxrP/+7XBeEELJvoy7NahGvmsaUGYh6g6BNtyp64Ty8Xp
	PxHQKGIc+8ibeUHKBnq9+kS0zAroseHbCSL1AG3cMy9hYfMGuRXdC41tuWcAJljsF35YYMR5Dyg
	KKXLWfoidoOiagIkKvXDMapMoMv7E6vbYqNjtqxKzdV/rAoAJLSJX5B6FJBpH0YO06x0HMckN+9
	SmzEEKZjjG/BJ1iYN9Tk1g==
X-Received: by 2002:a05:7300:1911:b0:389:e21a:d976 with SMTP id 5a478bee46e88-389e36c2f14mr3379834eec.35.1797010782822;
        Fri, 11 Dec 2026 09:39:42 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:108::242:99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm8105644eec.24.2026.12.11.09.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:39:42 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	quic_bkumar@quicinc.com,
	quic_chennak@quicinc.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 1/2] misc: fastrpc: query the dsp capabilities during probe time
Date: Fri, 11 Dec 2026 23:06:53 +0530
Message-ID: <20261211173701.19260-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211170726.3263052-1-anandu.e@oss.qualcomm.com>
References: <20261127-master-v1-1-f998ec22497b@oss.qualcomm.com> <20261201104847.46613-1-muralikrishna2444b@gmail.com> <20261211170726.3263052-1-anandu.e@oss.qualcomm.com>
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

On Fri, Dec 11, 2026 at 10:37:26PM +0530, Anandu Krishnan E wrote:
> Agreed, this is a real deadlock and not just theoretical given how
> often the probe-time query is now in flight. I'll rebase v2 on top of
> Vinayak's "make put_work scheduling lock-free" fix rather than trying
> to work around it here.

Thanks, that sounds right. If v2 depends on it, naming that patch as a
prerequisite in the cover letter would help whoever picks the series up.

> I'll scope the async query to ADSP only in v2 and have
> the other domains continue registering inline as before.

Thanks. The ADSP node will still show up to ten seconds late on a DSP
that does not answer, so a line about that in the commit message would
still be worth having.

> Worth mentioning: we have several more capability-dependent features
> planned on top of this series, [...] those follow-on features can just
> consult cctx->dsp_attributes instead of each one re-deriving or
> re-querying capability on its own.

That answers my question, thanks. It would help to say this in the
commit message too, since otherwise the next reviewer is likely to ask
the same soc_data question.

One thing to check against the ADSP-only scoping: if the probe-time
query only runs for ADSP, the other domains still fill
cctx->dsp_attributes lazily on the FASTRPC_IOCTL_GET_DSP_INFO path, so a
follow-on feature on those domains could not assume the attributes are
already cached at probe. That may be fine for what you have planned, but
it seems worth deciding before the follow-on work depends on it.

I am happy to apply and build-test v2 on linux-next when it is out, the
same way as before. I still have no Qualcomm hardware, so that would be
build and static checks only.

Thanks,
Murali Krishna
