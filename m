Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922856;
	b=xoZOTUNMYEl7MZgx914UyrG+6lOy4vOBZJRAqO+c1qKZwJokkU10jAs2oFJ9T4Fb9y4j
	 rnwzs/LLp7x9+QxwGXWJfJiHL6v7QAJuM/C7kDsWK+wlryrX2AJyJv83udtHC7k9PYz3T
	 XiMgMgP8H9ddo47fkFI9xnKqfVl2lLyMfx1fdYwGV+PimWG5DtPXdmB8q26RRnqY5eC8p
	 hn//OzIBx8NF5wJ2ullXn38FiCgyTRkewnwGQU1HPWC9Vhoi3yxVHCsqBbkJWy7nv4skO
	 Cy4HDTIj9GnkzjaxPu2CJh2ORyarMs7Zhl/CbG8PX0hYesNuZ1rbz/mLWFLhZA50uSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kzpgMPwUFM1BBC2owOCBwbbC+L+BmDqskwl9WKwzXR0=;
	b=PO8Qhm1PH8e3O3DDe7m69hdkXhpIq19dD8HuxEYhN66vFvUhPFQ4wm5Dl9hpZFoPCLyY
	 yDFJj45rXgfkbIL1+ghteTuFoHjStkRNZxQQhnowbg/Euth+GZiV0MHMtsMsVWL8ddEKS
	 5AF/sCCFTrDV5Gp12GSfVMJP6jVgYwWaBGKGILqMYQ+mF2ZLvCPwhpHeRtf1JFrhw8ybb
	 qjVooeA92vkjH2zSACFDngTj01kXLWI3Xug3xq2NLAJ11fveGvAbcDnU52K0YrIcg0ztU
	 DrHlQzgHOLC8k/vz5brhHmbogKyOsgGAXoZ2lln5aYrpWQcgwpTTGfL+qYyB0pDyIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQYpS1FN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EEB606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQYpS1FN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63DC1F000D9;
	Tue, 22 Dec 2026 07:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922856;
	bh=kzpgMPwUFM1BBC2owOCBwbbC+L+BmDqskwl9WKwzXR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQYpS1FN7TnI78vuytSTiGS48ihiEC4b9kb8VI44GiosU9o3I4sGsOGb0wZQd7A0B
	 ZxJEtC9Qt7mLKGmKqVdbS5ZlPi6TGdS7i8h+n89E8rmSxwLEveS+6ZFi4vZrOLbBf+
	 GmBS50BRsr9kqlzTFVmzKUR+88wQSpxRZSpIkDL/7vXhlLppGWVMlguot6syraU70/
	 DSIkGIzMfr4co5dLLwaml8qvfAV4FCF0xCo8eyUiEB1DK6Bak/8JTMqhQ/CtZN5d2j
	 Tan/OXNJjTp1PPo1vlMhZyY7JTkJ4W5Mya5uFzC4fhJCq+lDVVStbItG1kv6XDMNw2
	 J15XLYFdI87MA==
Message-ID: <sashiko-outbox-283906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] media: iris: Fix leak of the formats in the
 iris_open error handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gourav Kumar" <gourav.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-2-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
 <20261222-iris-core-open-error-fixes-v2-2-b07d9f17564c@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 07:00:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: iris: wrong Fixes tag for iris_open() format leak
--

commit d451303906fb7c2cbeca03e1654c1b26d61a2253
Author: Gourav Kumar <gourav.kumar@oss.qualcomm.com>

> media: iris: Fix leak of the formats in the iris_open error handling
>
> If the instance init fails after the formats were allocated, open does
> not free them.
>
> Free the formats on the error path. As open now frees them, drop the
> free from the encoder instance init so they are freed only once.
>
> Cc: stable@vger.kernel.org
> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_=
setup")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>

[Severity: Low]
In commit 38fc8beaba55 ("media: iris: implement reqbuf ioctl with
vb2_queue_setup"), iris_vdec_inst_init() returned void and iris_open() had
no error path after it.  The failing error path that leaks inst->fmt_src
and inst->fmt_dst was added later when iris_vdec_inst_init() returned int.

Should the Fixes tag be:

  Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-iris-core-=
open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com?part=3D2
