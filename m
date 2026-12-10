Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894468;
	b=JGRPnL0aOiVBVVYltrW8gx+TgP9Ez1fgIaoRjukiLxfklbr1ZKj14Fi3fH9Erzem71an
	 OFQoi1hzDGS/yrbtVxlGRvWNMh2FpvlbRTXwsHw80xXEQclaR/iXhRH2zjCLe4lHSNAOP
	 fgxfEwEYQQ9oscBUnHlH8MmrL0D9zqMZDk5tdhckSQRc35JbgXcmPs76bhkoy4zee2SvB
	 hWizDct8OCRIuImuRWJW8ZxSHyAVb1fQuYwZh22ALuivR5ULa07KcK20iwPQ02lHiIXuU
	 C7o1L0gowmwi/mFgxGXti4c/wj2/vX3vq2Gpy6xJkekUXO2i2y6mIvkTPj5pR6toS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894468;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=kHOxYWej5A51finOV1o1NPRTg+Fhep2/BBsl3iQGhml7y1rYNGQ0T+ks0H9fwL4qpSlN
	 RJhK6RP5cpH+A/q8lqzVf+WQoYXZdfErcbMfTGGZQRX2TSKfLEZvbeh//l67YmFebopS0
	 s5LQ7I2rqLxf94ujZEgySSlh3Wcq6BTGVyXTwRBVmJVoBpjQ48G16NZa+kDD5Nx2ENqUA
	 2xXll8yDRII+10efEIQ2g/u5dgT9sQN9qvBux8rdx3k1iA1owomCgNrcTuEWevpNhJ2Vm
	 DCTPaZ0V98BVvw2R/BxUzlWFkA7ss3EAYenP32QzzxIvCCVY7U/w7MlDJJJP7IFTLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=nZIgbGZG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="Hk/v/3yp";
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEDD606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=nZIgbGZG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Hk/v/3yp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894466;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=nZIgbGZGQIj2y24Aby43ZuaXBUenOsc+9/lMx+z41qpN+ADOFVJpaa+Dn0i/hmcy
	hseeG2LNwNhAhTMxo6ypGnAY8fC0FuQpxSC4R70zRk2pZPBLKzXqIATXQjIaOy4/r5d
	hNxzfJFIGRgW5asN4s5OaBoHq8Yj+tnF3W5XJWKGMYwkVxHTH089m/qWrOipbyf9tCt
	2MW23/TOG+/IsPdKhPfUtvUP4+VakveKkZ+Pr0wZ7Rtjl4kG3JdxGHhwnBXEHZV97Cv
	rgw1VMNBQVVm6Sr8gjXjtipW1dkBE6G9ug68vf5vaCcxLEQRfs/JkvizU/4SygMrgVu
	ApnpBgHjdw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894466;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=Hk/v/3yp+KzmzplzuY9U3TquO4JUrqFGa42ZkuyrtHFYFJClLOZgmTPmOHazgFuc
	ncRiZb92KRIgRIH89rqPkGlVWt2k0WdKN2vahWilUHbENS4zIha/lZespxVWtSVEzqx
	HOq5isP6eugcKJ6Q5Jw62pyBbo9k4IrpXMAdahzg=
From: Customer Care <care@chinamailservice.com>
To: linux-arm-msm@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8B?=
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f41a2bb-2c90ea52-5296-438e-90d3-9ae7b36bf058-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:21:06 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8D
