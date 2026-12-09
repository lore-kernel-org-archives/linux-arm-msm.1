Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810821;
	b=TB8TMPr6D5yYrwv5Iz6g4JVBz4RpppPSyAFQ1Fw4olpo0PSNerFPz17eENHeYQ65rSxP
	 22BWIBY0OCkm7QCM+SmuYWRqvavaWZSUDhaxhTDcYxl6jR73Y8DtUD4Lun4mufp+pjUsL
	 PHiP482ARX4c0xQ6XdLvm+PUdZUamNlnpGDIVebdo3G3WuE2YRgigP3vpZBW9ilxmERJ2
	 f5cMQoZedZ1WOYw0OChsqG6eIksap0o0kTcNJcZape+K75n1Zge7UBOdJEBwECOqp9J74
	 Acz1wzwrZhPQCGP2momBhMhj50R7yALUT4wtm3mivxLd2Hia7hPPzwHhxdsVMeqU1cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810821;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=z2ktTo4KLioU9Ef+PBbfwYrDQ+qOYoqhjD7OlnVBCqfl0X0YCnhEdYiBhKgR//14stHr
	 sFJu3sa+GWcPHSRUb6BKS2WA7tx8W8bWlFj//wt1DGAU/PIyvVV8o96Mw/vMDaNE2l0/4
	 xPvXjuAMUTFp9k9vAourHqmZq6YNCz/emCFtMfQ1lc9ugC+1QHQR677efMLnzWpJP3ESB
	 Qk3n29gPrMeA0INNbQdKgD+/1o5XooISAN54O6P69aP+/2xlQ2f5+8O8Bj47berr/OJiS
	 XPZ8YSfV2JGbml++0cGNAgCtVCNTqAzmQ2EHQy8QZMTN9ev7kH8XfW1qhBKgWs7rVLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nJaEGVyD;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C52E606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C52E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nJaEGVyD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810820;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=nJaEGVyDclfv76udHkSYEt8F0uZpth69pXr6YJvmKXnEutlB6LJHP7kvjHfgupBS
	rqYBrCuKWyiUm/gq3D4BqtOCEY3WLnsNFVEE9mE+RVyL9IbYK0NBCIbpP15yEK5RVU+
	KKFjWUfIuNrqE+CRW5cOvn/F5ceN1v1jQSwRBGA0=
From: Customer Billing <support@mslogicmx.net>
To: linux-arm-msm@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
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
Message-ID: <010001a25a454a82-307348ea-9afd-419f-a899-54a1d560d6e8-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:07:00 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8D
