Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650371;
	b=n+vXP0TtUphP4LDh99COTbThfGvbIW6w48D2vFJsk4gQ4W8XujmoMI+FPJadG0fQdDe8
	 85a/F1CUekcGotx6xrd8HqNxv1dkXRChZNXvQA9Ln8v7UsrBTB9aOTQkpyiEOFsdLcHwZ
	 31i6pNPTdjmS3sOzhAtzLZNqfRApUm8GmfzUHjlXDWAeDAxi8if/nFlO+74j+cTrXU0WC
	 iMLkIOhUd2EMjyOWCM4F4qPeebVmrfrx0iptgYOqEZur35Kl1ESjYSZQ9Vi/CImgOeyy/
	 GaMXPP5+BoCdB0CUO3MVjX12HLHnovicKy9LbkBTxxXdBhmgkalFZKSOOX3PAWGqXrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
	b=jjo5jTisiL4tfQ4T2Yc4GnBggyQrJ1SWrDpsERqpN2m4ORD8yCiYQnWb68jVBpFTDtCU
	 9/HhwmzKNNhfX8bxCKE9Idv+bhBpNYCJhR6q2Ktmgc9XoXxQTaYj39yE47H5pQHTsNm6R
	 uR5wBqUd/ssfH/1umWE4abo02WNNnzsjtxxgh9TxEhdhHTxES/hJRS8ZF4fmXlr6HZn9z
	 ZGLRcr1+CjxFVNb5r74I3N7o+BJ1wtfW8jLi9I6qzXW3RYmaNFS19VS9y86Fu0diBXJRh
	 fBLt6gP/wPlEcicWMTzeBPi1fL+S/eNnrNwpZCAV43GeLp5MDg7Wxp7JB9JR/q2+eOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odgWbiYv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC617606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC617606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odgWbiYv
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4fea434bso3981149e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:32:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650369; cv=none;
        d=google.com; s=arc-20260327;
        b=OWofN3ssVyJnliopSvUDf+t1r6IvAJDEcpscuE8MmA/K4ZV0wBHkUD058lmvVRL5yb
         N7wdoET8QJS1XEsUtNrE7nHXQa37aq8CIOdbBT+WwuBboBdu4DlZtwNS9bmM9GmpBSoQ
         2KGWG8b9UCjPXE8XbVUql88ZOrPPuwQEHZkqi4T/TysUJmcHXhOzIFWFcPtuDICABLOW
         YL+XCEpOcnmMPrM2diSXKIPSaQJfzLxIMdQvWTcNIXSIHBVhIH61WUz/V/065msAjmmn
         0GfwtqQKSjkHYZeYXEIh4Ak0jPffzt/+bbGBdaRxzKPE6k4GdwkNFa7qP22JZ7LlR+wX
         XlTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        fh=CW080q51SWoge7h/zV73OzLWuOQ39FCUweIEWe834fA=;
        b=PgOr7R6VGGxav36Si6cKnkdjsjTux8Aa2VxPeG8j2/srOAIwpXW9pMJq23aa+fZSgU
         9FsLRGMXWUjb7gbfqc/qKuSQj0Me5RUBjgaCH0L927cZSpNuPbIDxDQ7y2xHYoQV2JZD
         yVt40q7xchAnYlN3m/CStyZE5tsm+I41UnTAWFMY9vPi+fkfxISTR7aS4wSzxixs3CNj
         JgIQTIJIYqUa4SoBDTlntLP39Zuj8l73ZMi5nIVi+cA8IdSEzpZ4l5EmSqrctyjZOGBO
         GGie4GktZrRFe+zqMN70QPY2d673ONe3KMQg0EgU08hCLH5C71Ck3+nFReUcrjKA8RFi
         kSmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650369; x=1797255169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        b=odgWbiYvuqCmktszOf8sHxVIGCiyJak8lV8CftizamsdbEzxyX/MLBLl6WlogEBavn
         CMDswx2KtKTd+z4DRVcbE2jaWGtTie2bqChsRi8yoiahFqYYpPCbAh0+L5DhxUGdLgLA
         rY+f5Ioj8Xiu70K9P19ZSrExWJi82Lgp78q6VYkwJzQlPQfriWWyWUSQtq7c6QSQv0zR
         Bu17aAI+AnliHRH9KAbxrNaG5JpNTYvjb6gUuMclwP0QShnynAgOPCnqkntel6xkr0Gg
         9Z/4T6u96eNRNKXBtQzAaK2zyUNhkEeVszV0XFonXg9tMH2avws1C6cEAur5Mq0rS+Mz
         JN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650369; x=1797255169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        b=ujfeLWXqngJiOw1nw5/qTF+yqNmBUvho70Vxxq8z3WAB8fwsZHFhPUmN4X8+LDdcis
         IAObOfvtmgI2Pu6wwNfntzfbBBlpiEz0wyFi6olgu5ouyu5oI1Xf0mC5s7zUM5GbxjhO
         WTGmA2E+8mV/eixeP+v+3w+zdDLdbmBAv2/p7dcRoaaldbxsPmpIk6jBWKid5F4dmdN/
         jQ0PFzwg25k3dxbL3XvZwZHknHeZpPkHbkjrYz7XAxPq7whzDTLrKObPFvZyN7tv8RWg
         /uHygPpelq+9n1Rm+hwCZlPd6Aqi3UEVyETP/6I0nY/8/inSEyelhUq5AwF9cNdFMlf7
         le1g==
X-Forwarded-Encrypted: i=1; AL+hErEfmi9fPd6KOnARzmeoR3ZyqDiPJNjpLk81+Q3goTJEM2qSpVautm/i2KXfELyM7ZhnZwKF/CDeoftx9+LN@vger.kernel.org
X-Gm-Message-State: AB4q+uGjMgQK+DKl3sgGoYps9ersG2pGjfEWCAGjolPu48Dhhy4uu6Ql
	auyr1q2f6wE1O8WtqXPL4+5g8vkkvxvThndRlzQueXVSiAHRckMvR+ELIDRxd9FwbaRJZ99OgVL
	vqmcSoa1DCHoeXN3jCltKIecb+SHNqR0=
X-Gm-Gg: AZFdTZcEVMF/P9U5B0KpW6b0E5L2ujhpz+DcLSCw7Y0r0mDwBFoy2wE2b/eapOg2R/V
	LZYghDpVCswe81xoe9bMyxQi/ppTN9Ka9Fxe2+6njfzF3AQUmK0RQPVQmDH6ERSeyqaOD81x0Ir
	Jv9BJVsgsC8LJcUXlMeIt8JSNy6RL3XIw+9aFD6QqUkLDd1TcQsp85CUrhti5voyFWLtGGQllas
	sMhnaXcshMpV7eWMqMhA8Ldcd7YmajymxiL5LGj+tYuHqSmdPcZg/TT3pljjNmq/rjGyxonnf+O
	WDWs9DWabRtFz4O+pu03OBxMLAvFQ/0JV97hU/M3nOdz9lodxnHAdIZ8OBX9g4ZE2RLeCKOGbPq
	1dx3BPpNo99YRvRPJ5Dgmr/BgRBx1fD6uKA==
X-Received: by 2002:a05:6512:2204:b0:5bf:d9c1:58d9 with SMTP id
 2adb3069b0e04-5c3861e4700mr2222912e87.23.1796650368941; Mon, 07 Dec 2026
 05:32:48 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192550.1426401-1-jeff.roach0@gmail.com> <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
In-Reply-To: <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
From: Jeff Roach <jeff.roach0@gmail.com>
Date: Mon, 7 Dec 2026 07:32:37 -0600
X-Gm-Features: Aa3M54o_PxLWEK34FF_T3X1giE4yTDKTxFNu73AKAK8el2wv9p4cQKeGUCXkQrw
Message-ID: <CAAnD8RZnakE-rraWdPWpT0kffp=MMYFSfQxwFh_+DrVTsBVy8w@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:58=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
> > - Keep dr_mode =3D "host" on &usb_2, nothing sets a USB role on the USB=
-A
> >   port (not tested without it)
>
> Could you please test it given the line above you mentioned you have
> a way to do so?

Tested: without dr_mode =3D "host" the USB-A port doesn't work. dwc3 comes =
up
with the role switch in device mode (usb_role for a000000 reads "device"),
and a USB stick plugged into the port is never enumerated. Nothing on that
port sets the role, so I'll keep dr_mode =3D "host" in v7.

Thanks,
Jeff
