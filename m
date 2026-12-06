Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585851;
	b=kAblzv2ciEStIHxeXWtH+JgutWbeFSskvJUWSOTjA5I2/nDDYNJCDX2kV6Dg+zILih6m
	 uDsz6J7edSY1bYNyftIWFuntL9hAn/TssjANih76uOrMEjBDweHfbzvzyBywZRqACgqta
	 1yFpb5Ecjm45hhovMfNnugfVmjuz5m2Qde1dox2oVqpZArcaM7ngy5SYhVXiYYGYEWKKT
	 RY7e0C0l678vy79cwEVWuxxnA5qW7A0mwlHavR/CPJFmDfMhE6vmrlxLlGhtdhtEcxXtX
	 y5jDyTIyzn4DnF8kdyZdiAxplfUzQJmAp8lzhatjz9LhFTy1o9TjBGcvrZw8lhhWxlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HdVPqKpzSDeB85HbNOa0ZF8Z06cdQi016F5FFri9/7g=;
	b=xU45sUAtGtps9dWNhhLqPPtCgIaZtoBVMVryWVYQ3REpTsTLmu9cmBVzM9T1Q40ssx+o
	 FM4It7jqEGzoesmlQjkaVA+Jj492GvJLMtrT4lSJ4GX4ALX1wbKCaC+I8Oo9DN2cpbDZT
	 OuHgJ9/DVaSS5Zo+rz6PU9RilN+fRh+S150QeYZ5zuNeCO+vgBn0ReNIFMEtQuv+M7+MV
	 PK9avxfRk+eFdY78U2tOPirz0odnKA50Aa7diQD9X1odj6cmyiM9CRWcX5Lxn0zI6xU4q
	 mEFh0tpf14BQPWebagz6j6nG61oxXsh9U/s8YdTvKBpV5ro78eRFbB5va0NW6l5+/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acceHjiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793CF606A335
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 19:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acceHjiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD1F1F0093B;
	Sun,  6 Dec 2026 19:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585851;
	bh=HdVPqKpzSDeB85HbNOa0ZF8Z06cdQi016F5FFri9/7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=acceHjiTdvd8rUypdPJCDMzwik1phEkq9WrbeIUh9Cv+lqw0CB1SlxTKoq167an83
	 O8d8QTXT4RiUpUSO8guTf4KEENPz9i5PXG+T50Llf+PwxCoClSJ2hMJ8lmXMVuvQH+
	 M1BnhD12KvRuWQirMJ6L/1ghiGJwNqUkPdUqHvN35NAg1pv6j4SE1I5ck8Cb08Iiw7
	 CCKzsfMMNh9KWlMzLYZsr2eEWipeqAY4o0T9LVyCotvplA8MEkoSDxG7xtxGB0T0Vw
	 rQ9GuwANhO/DQEgmIkR1qtgc3OODVZVrjXxoJb6y1RR+yNWbloU8D8oLKB2dfn5DHq
	 aeFLqg/hqkY0g==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] firmware: qcom: scm: Register CPU context save buffer on IPQ SoCs
Date: Sun,  6 Dec 2026 13:37:23 -0600
Message-ID: <179658584173.2764422.5924855861944595441.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-ipq_cpu_context_save-v1-1-49482c33c791@oss.qualcomm.com>
References: <20261202-ipq_cpu_context_save-v1-1-49482c33c791@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 02 Dec 2026 16:09:58 +0530, Kathiravan Thirumoorthy wrote:
> On IPQ SoCs, TZ can save the CPU register context into a buffer provided
> by Linux when the system crashes, such as due to a kernel panic or
> watchdog bite. TZ writes the buffer address to a fixed IMEM location,
> which is collected as part of the RAM dump. Offline parsing scripts can
> then retrieve the CPU context for post-mortem analysis.
> 
> Allocate the buffer and hand it over to TZ. The buffer size is SoC
> specific, so carry it in per-SoC match data. IPQ5332 and IPQ5424 use the
> same size as IPQ9574 and hence reuse its data.
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: scm: Register CPU context save buffer on IPQ SoCs
      commit: afc094efbdee5093a34df57e88a16e1cab57bfe9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
