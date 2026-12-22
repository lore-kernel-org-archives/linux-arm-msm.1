Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958716;
	b=rW5hvMIRTyf7icxJewPblP9tXcj5APbmuz34JjNpnaVIQhtjzJ+z4nxbi9BhlUIZ2x3/
	 Y3K3fp6RlDLXwS/N7ft9ySLGx9RNP9Ju1vT33pWvirkKkA/za3CEME7mn6F+2f8hdUETP
	 gioelPsF/+o0HR81tKZQnx3vj4d95JNwikokbgur1S1RTXiHkYyo8c3W+DLMy9pf9lKR1
	 qFqmUJpMU+x80HCnD59/iUCcUwrsAZUPbvTHkDH2zfkhYb03miz+U1yG6Ibn2VY/MJgw5
	 IRWKoq92qA4vFUh2mcf+q+A/07aJWfUBTF62KwzWDcwI0LSnWCEpPOt/8Iz5My9/GQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
	b=5VXEw2gCavJXsPvqXvKMjAbSjDwG3m5qjhV7mH96NheTcAISpBvYy1baDS67zI31j+cF
	 HRtN/m83q7fqbntYKjmrybAeMDhFLPqMxs7CyOpZNEPrAUWsbz43hza3lnXP4veQDsY4M
	 U4JBPzYfsMEy18yIiZmoMp0eQRKXpnXDqkszVwvW9X/AafWhKTMLyHRa0RebwtoWQrpkh
	 LBdMEZjI/v/E5FyN0xURBphQzprfd6BIoLIWaG/eC0IzbzmpaI43WvnE+qFFucM7uk63q
	 +CtOyjVM0LkSQQVhTYBcfePU2nNp3Ow6cNLl8R6cSju8em0WSSPLO5ImvH4eKbnSxuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TxT/TSDI";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810B2606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810B2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxT/TSDI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1166673eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958715; x=1798563515; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
        b=TxT/TSDI/ucxGGAkjpZbPCYIoc2Ux2Fs64svsb2YlBCcachlvYaFpnmDVPNa68fHny
         QJpl9zeswxFp2jTzRsGXGv7dAFfKFx4TRXURUzLwOyWpjje+XGeAMPGdaHqXoO1yMZnp
         MbQdej9IMH+Ly+8pr1gW3J8PUeEnq9Bja/BrLXrw3MoysNOWsruZrDBiIA35w0zV7xQp
         oFalgE6l4qVocGjEL2H7ElhLd/HNLrnGXGWOfNNkYtUgeVQNRH9R0vEBtivjUWPMOT6i
         ri6WTgNsYbjbuN5sGtUxlqL8IH6wFlyZQAeBMCdyNtwr2HFgJTWarIkdoDNidsvpkhj8
         PhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958715; x=1798563515;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I1ownCMJLOiQT5gsahfJ5Ru5cy+EZIUaHjdEFG/UyK4=;
        b=St3GSW6PNbBQwxVkPqMDjkV5JJ4Lw3RtAqGPoRl8U8WAr6ZA6+QIL8pkMlrQHxjrje
         C2amqoZflrEy2Muu6B1SQJBxmdd2eMT9RQjDNYxQAUmWhpFwp9DO+L7NgDE2vPEI2XrA
         5kUyEnvGT6dvG8V2NZkCYuegnHUyt7JGPxLuutw06aJiam4vONjFrEd2UHtDyQAvi1O/
         8uoPyWDaBdh7GUy8WzkUDkUCvWFWVjKsm7kOYbWgoknbf5m2RkDa3p3R4cZ7VV+SbYSj
         InMJnSDGsp41Xmumiq04jVN9/3rMiVDp2crBY+DWPM9Va6jlpI4M1KBw6/WimBb8lVGu
         LmPw==
X-Forwarded-Encrypted: i=1; AL+hErFBHHyAkz0CQQvv/Ax5C356XO1r3YSTRU72IsEG/drEhf5C6TlN0ID2pYrLf1Qlcin+g+aDUu7Sng3mI8P6@vger.kernel.org
X-Gm-Message-State: AB4q+uEl86uy6qIJf2Hp79eT1lNVWLu6XxKGQ6YlKEJ3Nr6S8eD68J7x
	2QIqEz8sBDlV9Sm4bv88QR1z4lKSv3vo1bTo7xVbOsy105/zR/P/ZZVpw1ZNpRuO8zI=
X-Gm-Gg: AZFdTZf5HhD8X05uPLlIvjiaia6pu2j0Y/FN9jEZxqi7egEn8NTDms/kud5adIK1wbm
	QtKdgF53CO7zeWllssrUdPdrMgWbKLMisry9BjbOiXKsPWILJsAjeEV1Pp4/GZ7ECSGEIFZ/8eq
	Lf9GhtGnAPAt6/9Wt0OZ2kWV/U8gIkkAfwKf+lRC1N0Grd+Benwv1GDTxOuo/y4dWGK41xcBN20
	c3NKnvnFddICrJUcnZgjgVsrMPNyv1V1ivBCS7Xu9IlbtsjvgizLMTGS63aF/h4qWMl9AuVPIA/
	UPO7CbdF9z8uGGR4ua2bkET66WOC6/AMPsqvNe/zR6QqPAwSOGv/j8jFLLpeL9eiYwS3NpKTzxf
	7w2MqDTI8fb30c6NUMjRHwAJ5FCGXqvligd5ApiZwaVTKqa2KVOL4tDDkePXrP05B9FcMY3iSVp
	I5F+yWhM77bOCVBPCkoBdL1B89wLOhqyQ0igb61DEdGAlfbW7fVPDzSCSMGyxViEeN8DUzx6TrW
	mjpR9QtnjsWmsjmxSJpnW4CpDKqNK/YPV2PXX8/BV1OIOow6S0CRs/lYzPXIq6AtdjK9Ua7zXPz
	BpFCykaQmaYMJAxdpr8soEMhgvmvVK0ySaxOqaXaSbBrOF4UZ0vi6SR2roWNmGBoTEAlqrNnp94
	d7nSQtjTUiK55UBe6JhTR5ROkIY3lsmYv+lXArMV2
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr3478019eec.4.1797958714993;
        Tue, 22 Dec 2026 08:58:34 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm35052953eec.10.2026.12.22.08.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:58:34 -0800 (PST)
Date: Tue, 22 Dec 2026 23:58:30 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof Wilczynski <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Do not power off a PHY whose power-on
 failed
Message-ID: <20261222165830.Pf13E%mhudan21@gmail.com>
In-Reply-To: <20261124151615.SjIkx%mhudan21@gmail.com>
References: <20261124151615.SjIkx%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

A ping on this one, four weeks on. No rush intended - I would just rather
find out it needs reworking than leave it sitting.

It still describes current code and still applies: in linux-next
next-20261221, qcom_pcie_phy_power_on() answers a failed phy_power_on()
with the whole-list qcom_pcie_phy_power_off(), and still returns bare from
a failed phy_set_mode_ext() with earlier ports left powered.

The one thing I would ask a reviewer to weigh is that this is not cleanup
hygiene. phy_power_off() on a port whose phy_power_on() never completed
takes phy->power_count to -1, and that outlives the failed attempt: the
next phy_power_on() merely brings the count back to 0 without reaching the
provider, so the PHY is never powered up again and nothing reports an
error. Where the PHY has a supply regulator, the same call also disables it
unbalanced, which the regulator core answers with a WARN. A host init that
fails at probe is fatal anyway, which is why this stays invisible there -
it becomes reachable the moment host init is retried on an already-probed
controller, as qcom_pcie_resume_noirq() does through
qcom_pcie_host_init().

Happy to resend it rebased, to split the phy_set_mode_ext() hunk out if
that reads better, or to drop it if you would rather this function were
fixed as part of a wider rework.

Thanks,
Muhammad Huda Nugroho
