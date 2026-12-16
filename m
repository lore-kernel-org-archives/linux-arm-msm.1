Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386287;
	b=YyzjUXrJfkFMS//QwTLljp3ARQsktgo+PU/SvnWw3TwVg0r5YFYTBLIYEawKzggfsUk2
	 BHVhCuETmKn8YZNnc1+BKLs+dJfP3EtBG3RcPCQJoI3JoGy4243jMjJXv7EHmDaJUlk/W
	 pO6KjJ6GNm1ODpuv/XWCc6h3xFVJneKp3oVElJeB73YyBR7oNihVgU2hl0ogRAqxxpvx/
	 6j/MBNqr5ydb6Qy48PEiktjXKeINwQGAFgpShC0+gBB7LhwuEByFouU0Om1OJjT/8uObG
	 8AiFeaz+3Dwz0PFl+5DgvIbd7/e46BlESX+pAQJBt3Dk5DrqqHeoY/5pjZ81c9EU37A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
	b=e1DQ7yFOvdusk5KqSCw21z4dva0NHKitS9j3/MnUI5AlT60prunVNksgozKNbWM8HIBq
	 reIktiViNPbvD2hetKdvlVX0cHoaPDzDP3tiO2NCsHYEdYW0/Ao4F0i7JZAXiL9eHn59u
	 wSvvl4iXdIODevIKPoPhZ3W33OlSpWF7ptAQQsi7eGyfK7nvJtvp+vUwl5hfsZ2BNVsnQ
	 TcW0sDEjWC17Gxse8UMLtUB0D6qwT3zUACWhF5CsAc4MAUUqnWQSd+wRSjj7f8dZsrf+k
	 Ka9cT9wuFMIKCr/6jn9vGpo75tzY+AsTATocazQFtw3vREKQSIBxSNcpkSaEWpYahfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqjAnn4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C39606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C39606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqjAnn4
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213f004a14so14468006d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:58:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386286; cv=none;
        d=google.com; s=arc-20260327;
        b=I/0U2M571RfKcHR6O7DSJ+CHJnlKaPiTkRXQ3srkXJ9b9drL7j3CB30KQ+JdC60vDB
         cRUheu6EFTKbGXtp6v9bS+KOFMs3I87hdDiQxr6CIFZeIugduj50iNF/mfnedwtEmsJC
         vkVwGuvYVGKnk7CziWqX0kMZBW2rZYg6aqEHzVeGhXy/O97wN+hHE6VBDxZFsgtrfg+/
         ZR+q2/nh/nXsT9lw6B0LqbmNWAhXMWM4MoyelPDK3aF27G7TSb5oTvnLfKMyXBUdPKuE
         xSxh4GWCSxeilIKP0VzKjf+dKGw/liRUptNX/4crUfkRRCUAEgbqQDFyeFNIyBESeYxW
         vcRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        fh=1+A73a5FV1CO830dBOCqjEmUH4AosExO1yIvA93XP80=;
        b=NV7phYNszW9drDvZmnYpZOueyPfPj31naXVezCm2UoaeuEHEqcKTLDm9QT0QqdRvRM
         JTBTuWc6RrKUytEl48uzDVLYgGpp//8ngEiCDj2DU7wQxo0d6xixCw8zywQsEs+DiED2
         xbXYR/dDI3/mNs/PoF5npuudB64VaR9sH1KQjyvkll+sYjr76oOm4SgotB6QhCzXkO+2
         UdiYDzZCa5SU+vtismKAIC37cSFi/5Q4lgcVjR+x9+V3K94O2MBeDV8Czul7c56UfR7/
         Ea5cQJStvNKDicPK7BVfN2/xoLO4ZnAJihr/jOytw079tkfRiTIMB4obLDr72rNoTVZC
         3Seg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386286; x=1797991086; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        b=ZmqjAnn4Pp/z00ttyGNEnbS1xLDFPDV9Svsl5gbLTgc50vZyRuPq3pToxTZInixsoZ
         ND0C0T1AnjcVWxf7pvaHvv8HX5fM+1/VOhlykg0JK955JKnhLL/A+GeZQsKXU9GutaoN
         4BMTTxnrMWVtd+c0o5/42bA77zOuG/gH//RYzhdiW8a1t3gTmsLzzTL7Z5Anmla+sSYF
         UmOKIjlG9ZA9PTksVrgRZ3kYJQycXs0jy90fSHfbCYt5wlHBSSvQbxFCwjGXyPHs5VfW
         6tsX+SHbD/CUrGFGH+cc/e7T5MG647KF1SnlSrCPFGCJhnx+vcKkM1lAX2FhRLZiRkX4
         JLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386286; x=1797991086;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        b=OejI4LdzSSrx20q0tKcPqz2fh4GQAaizJkI3K8zq0v4qZcTDetet+G/dH7cMr4aEhb
         ALsMiX977pDXltstRCPoS8f5YipMb1b+bOZ8YaElBjTOzaW73ifE1sq6OgV3STzw5wpF
         JCvsriD8hVo+KqasgcZi69d6EfLDq+BWoNxuZOeWd68b4LGpV856G1CN3IVzg4GbP22E
         NrOxqDZMk1wBrAUjzQOfRHTphvoO9WLv/+N2qEWJ+xfXE+yW7dDNt9/191yJIfo2kytN
         3C5NfRbAuIEfm9+iFOdg/7DNL8sGQjKNtoJt0jDBq7U9cVbIFUr5HRgsxHPZuo2Januc
         OBRw==
X-Forwarded-Encrypted: i=1; AL+hErFUj81ryQSfh/AUCddgwijKOS+bJKaieS4uDU29ZLbAuPgeOAvfGQVZWNyi11rHSb/USLRznm9wv8/CjCZJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFy0vw7bvk9u6/6XGo5Ej80CAH1fbK9ofp5y0g9Zir0HkGUiXya
	7My61Atnj8JOR7CUDoBNOZxWN/cPyqi8QLdij9jqlyaC7k+VbZnsi8SjsETcUHA7p5IUs5NF+Bm
	AgEOtmdR+8Szkw/gWAFu71ukQyqk7WfE=
X-Gm-Gg: AZFdTZfzrqK9hqhCUknDwEKDtDzKh+s9boiWcn+/CzxL4OrnGafKqpBhnQwaVD6peIv
	EslBpxe+Mr8u2eLkdQ2fqLwBgJCv9f+klPkBWyb/VeweIOpRdLaWU+u572VIDygjLBsrtelQrOs
	okFfNQWdAy+ZQbH1hZtqoGzkLVl01yX7hpZD9T2HecnI/6U+Lwn6/59w+kLCuUbHpoRJ5er6bXH
	mWarCqlbjIDIbrTzK+ddKaIHJRqLX+sNWo8yD9zOSZqe9KuD71CX5BjJxajKp0es9e6pm7lhcf+
	IQP3GdaXQojHF3bdnitV4eH2lBQZiKltpp9VnyyVRH8Y1y/z6wrzrWhK5gDPYNK7KxpR1rxQnsS
	e0lPNr4D9nB09+X24VSD2ZbHPtZluB9Ibxg+YjR8udEMHC1cze2e4NjGfC42kYUEmjYRdea5rGu
	y3fQJDCfLg0/NQXl00v4g=
X-Received: by 2002:a05:6214:2123:b0:91e:8d6d:21c8 with SMTP id
 6a1803df08f44-924368400cdmr17984596d6.54.1797386286201; Tue, 15 Dec 2026
 17:58:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:58:05 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:57:49 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com> <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:58:05 -0800
X-Gm-Features: Aa3M54pFOZSSAX2yY9I-VZCpui5Vxm5HbkqVx3JXPid9V8IW3gehEft5mfdpUzI
Message-ID: <CALemegGwRnM6DwuGyXxd_spS5w3=fMLSRTe=UKontgpd6GAO3A@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 02:50:44PM +0000, Bryan O'Donoghue wrote:
> On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")
>
> Not the correct Fixes:

e4a73365ec8c added pm_clk_resume() before the ICC loop without
suspending the clocks on failure (and 907488352d41 first populated
pm_clks, if you'd prefer that). It also reproduces without the CPU
latency QoS change (b2aa42597d06).

Which commit would you like referenced here?

Lorenzo
