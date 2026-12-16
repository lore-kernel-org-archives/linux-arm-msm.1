Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392553;
	b=TTfn28FS2+oRAXSthIEH/ctDWur7GPCCnqEwRrF8UNE4L53E1BSThmBWHur8GMpNRSC5
	 GizQLvNbKzkjO+jGzvB9t4ho3fj9F32UwFmdi3RJJgDBNvamILlVTkLnpSqsPYdi/GFta
	 GnuHvJ9bdqPy6XAiMbKGv264I3Ymmur4GR6ImtHTt4odKSQzyWb5sojLq8/SPFZG9ZH6e
	 SHxXATXObsT6YcAxJn95d8anFtZbQBYIcoUlnVpHDG7cM6QNQBIAzKV/PvWbmPgXsG5b1
	 0zz9G7oHXpmSVMMxsJ07gkh/xuaomahO7WzDcSEQLI5SSYnd2WHRDBiaQoApnDagQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
	b=1BA0gyeq+0wU9izy+scZKFtlCI/JKH6n2/qimm1iV1dQZmWgFVBJfJyddFpcdJ3qhJ5v
	 tX5d10fUiHbucTxfCornQ6mWpfNegJ8DLXHVFw90pj6/Z7EJ5jOb6GzNbZ4EP3fekYHee
	 TglIXV+b2bTvx574Uui1B2XyjlV5Cvmrg4uTPbhYA0OWqJ1/Ncun3ZJ8YVlM4jnZFfebu
	 TQazBEZ4kxpf62feObqxQiCoZBIGng1BqAiw9VsXCnAVKytDYDDtsZ/eW4bLw+w6XLkDX
	 6sBqwDu2IzbN2HD0+xuvbK1x5xyzyo00LqOf+ygX3FOKkztKecC0qEqM1BFanbFCSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D7C606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55effa881b1so21043791cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 19:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797392552; x=1797997352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=OWN7gcTJ9iITJ61LB1jB+bNiGz1H4fXaD+5FM1Kny6/esLzbbOhlxHlqlyteTeh+Dc
         2O5tgmzUYuRjYwA+4sG6TxTCZuBAbIe1CYgs2aBtGbOmvIwA8miH6e9zHcYJe6geqrnz
         DM5U/EuafLKaBqsjPlWuvla+Yo4XB+73roM9/hoQ+5ljflLy12hRIYCxQkAug1Ks+gvH
         sMV6UnyMYiPwPeLP0BZXA0kOLUt21S/BEjUvAjLZqbWYexAaSAjZmRU1wn+IQzjDf+UE
         jkVKXfznZmkGZUbu+QKqMACTKQF6Z3Z/vIBmMhKYG/pI/R9EsFNBiJIZRxD7N6SunhFD
         oyaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392552; x=1797997352;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=PD1Vyq6MtAj8uhWbRl6xVwqbeoyBmo1CzjM8WvAksxUnRKHRosj1g9HpDiMqxccM9w
         lJiSQrSzfdqOD2RH6J4yDw0DVWckZ5SKyZ4JJNotK9PU9ysrHLWnjwzYxhFBHLhRUtBi
         ERDIkWGmI1DxSY64mfTgiOgMWGFwFTlrkxOPeX/TA/1Xjf+yhn3HDLU7Sw1n3Kgc0R+P
         /3JUde8seh56vgb6pXVOPRUz1a9FcgBpXqmpfN+1ETi43EDcUSryCiId7x6xsiFD6qjo
         TSWrVY61JXRB7+HqTfq9bfptDHSDziLMDy2kEym10hATdJ0sRhXdcSgEDbAaSS4+IyDn
         wjjQ==
X-Forwarded-Encrypted: i=1; AL+hErGqrqXu8dLA68I1QphLC30mdj90E0hoA838rqKM0Jyz2Vi/tTBaC1u7QYnt+bDYDfOtqqPtW+vn314KxTmP@vger.kernel.org
X-Gm-Message-State: AB4q+uHYRqK0+Z2yXO3yxv/q0m/cQUXhIxHOYjRX5DfvV41S85crrvDd
	t/ZyiiHx1MAj9ONrYUpq5hJ15aeCbqXoRcnF/pL8O3nV9cJRuQO4UxMn0BmciOWNNHkpi7dcbQ0
	1gIvFC9aLIg==
X-Received: from qtww14-n1.prod.google.com ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8595:b0:533:2feb:9fe0
 with SMTP id d75a77b69052e-5603dd14ee1mr23894091cf.31.1797392551612; Tue, 15
 Dec 2026 19:42:31 -0800 (PST)
Date: Tue, 15 Dec 2026 22:42:30 -0500
In-Reply-To: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com>
 <179725916162.3136.2291633406072185535@kernel.org> <20261214145758.46713-1-muralikrishna2444b@gmail.com>
Message-ID: <willemb.3679170a7194d@google.com>
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
From: Willem de Bruijn <willemb@google.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Murali Krishna wrote:
> On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > - [Medium] Running the new qrtr_endpoint selftest on a board with an IP=
A
> >   modem resets IPA's record of the modem's QMI state, and the patch put=
s=E2=80=A6
>=20
> This depends on the ipa_qmi.c fix [1]; please apply it after that.
>=20
> [1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@g=
mail.com

> Applying this net-next patch after PW #1236797 does not resolve the IPA
> QMI reset hazard: that series targets net (not net-next), is unreviewed,
> and still has unanswered Sashiko Medium bugs (dropped early modem BYE and
> an unlocked modem_sq race) needing a respin. Please fix and land
> ipa_qmi.c first and repost v7.

pw-bot: cr
