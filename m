Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.171.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427620;
	b=pAN8kNztASU5zGFeTUQmtoxwWyQikPBvIBw2/x/rwtxhSpR8Uck/aHRwLNa0zkyKg6lG
	 d7UO8HAHJX4knFIr65K+309p0GK0FFGea7nYsanp87KC94PEDVPg2VgakOg5FgkbRKX44
	 nwHjiScWRtZO7GjW9xYR/Xw9xRq0Zi4xvym8+IBou9yYDY6Lgh5XkFXrBsZykLJhAj8f0
	 ZtO+P3njm9ZhPCrEirjmUZYh2WY8GDD6gJm9ABQL+UMwWEkdAX+h2yuXUgMeYm1P3/0Tc
	 +L5zsCTtG+RYcN6ajNr812SqlthewnqMr6r4p2AkygB+YnAZknbrqjeJuwgLjqU4Mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427620;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Received-SPF:
	 Received:X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-PPP-Message-ID:X-PPP-Vhost:X-Virus-Scanned:
	 X-Virus-Status;
	bh=7Rpst0npO5EOT1iAowl4RsubD9DwcAAqZY6t8XoDma0=;
	b=dRrBV8n5GWbHLtg/CSKaRhj+ARk8c4Qev4kNdQiQIv7e+O6GTvi9IKsZZuGRL8K5DMzu
	 1Qqs+qk567TfMbefZsGjXDcww3CrAo1zDfPCGlmDLfx9LaV4OFhunR4CDpqk+t6PA67c2
	 o0vkLpYh/Hrejj+TlsgXhSAiT0UZIdlaX8eeBQ6LwARDDH/t8kfwy++uGZgreL/u2NC3u
	 a2cd3L9rbTtK5we5UK1NMwIXchWWNxok9iUDxEOJVQ7P/ea8lRE94kFowh4gpFQXJukSe
	 T3RRQh32riqjtNuPOqvr/AwkppOLyuXNc4UipSjHIGc4p8RXF76pQqdQFMixPyrgySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=antheas.dev;
	spf=pass smtp.mailfrom=antheas.dev;
	dkim=pass header.d=antheas.dev header.i=@antheas.dev header.a=rsa-sha256 header.s=default header.b=fH3xgrM2;
	arc=none smtp.remote-ip=78.46.171.57
Received: from relay11.grserver.gr (relay11.grserver.gr [78.46.171.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB6D606A330
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB6D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=antheas.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=antheas.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=antheas.dev header.i=@antheas.dev header.a=rsa-sha256 header.s=default header.b=fH3xgrM2
Received: from relay11 (localhost.localdomain [127.0.0.1])
	by relay11.grserver.gr (Proxmox) with ESMTP id CE9B0BD96D
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 01:40:11 +0200 (EET)
Received: from linux3247.grserver.gr (linux3247.grserver.gr [213.158.90.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by relay11.grserver.gr (Proxmox) with ESMTPS id EB79BBDB60
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 01:40:10 +0200 (EET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by linux3247.grserver.gr (Postfix) with ESMTPSA id D57711FEACA
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 01:40:09 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=antheas.dev;
	s=default; t=1796427610;
	bh=7Rpst0npO5EOT1iAowl4RsubD9DwcAAqZY6t8XoDma0=;
	h=Received:From:Subject:To;
	b=fH3xgrM210hr/3+185ArJHbiLDQFiWN3fqHTRI2IekM7TfLpYnG6Vv+l2wqI5Vz7u
	 y1ZuIxYl2SD3EGa6tzFzD27A5rv6Qw3IeVDUFlc5dws9iJg3IgB0w9toJr6dcxdQxk
	 a/Pp2kWIcRy/KtvnYwRMsdP84nG3S0Uy9+4hMIrML8qj2gNhSd0UDoI8l89BFGyw7L
	 KGnypt3iHkFEVS2McSCgydytBJaYaoXo1AhaYPQhWbwpPWY4qDzbwaM1TYE1v20LCS
	 u5Pmb6MGA/2M5DZhys7t29ly6o48JLN/PRlSGSFFiOAqe6IEupIwfE5SkSdDFtuNq5
	 tprp27+SrZ4ww==
Authentication-Results: linux3247.grserver.gr;
        spf=pass (sender IP is 209.85.214.180) smtp.mailfrom=lkml@antheas.dev smtp.helo=mail-pl1-f180.google.com
Received-SPF: pass (linux3247.grserver.gr: connection is authenticated)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f048476ab9so12306605ad.0
        for <linux-arm-msm@vger.kernel.org>;
 Fri, 04 Dec 2026 15:40:09 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFLwgb2ULzNlQ10UYpWPzme9xUpnUqCx6paFcr9TWwRaJrk+MO0vlEcMA11CwPAumet/DzmOaUYuJh4qEaK@vger.kernel.org
X-Gm-Message-State: AB4q+uG2vvCf84CZeCsOvonvWaZarHuN9AVbWFwKZMgwGfvjWVW5q5ks
	Xvyix7xdt/C2wLy/JHKo6VMHJuFVlg9mzptMaXVLb8kF99k0YcZd3q1LTX0/qlnNbMS4+OGISJP
	zGN2uH7if9/h/F9bOJvmdtq5hauQrNjc=
X-Received: by 2002:a17:903:41c3:b0:2ed:379:159f with SMTP id
 d9443c01a7336-2f1ba139d91mr30999485ad.20.1796427608403; Fri, 04 Dec 2026
 15:40:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <179642739300.1649732.12686872861267546062.b4-ty@b4>
In-Reply-To: <179642739300.1649732.12686872861267546062.b4-ty@b4>
From: Antheas Kapenekakis <lkml@antheas.dev>
Date: Sat, 5 Dec 2026 00:39:57 +0100
X-Gmail-Original-Message-ID: 
 <CAGwozwGG78C6kzss_BmPLkrm-0hGJu20nABFoocNh7iKnT9Y3w@mail.gmail.com>
X-Gm-Features: Aa3M54q_jUrblvrUoTtX7ao-bmooPt5DYKo48FU9GM467mvpQWAoR7S5m5XFo2w
Message-ID: 
 <CAGwozwGG78C6kzss_BmPLkrm-0hGJu20nABFoocNh7iKnT9Y3w@mail.gmail.com>
Subject: Re: (subset) [PATCH v9 0/3] Add initial DTS for Samsung Galaxy Book4
 Edge
To: Bjorn Andersson <andersson@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	Maxim Storetvedt <mstoretv@cern.ch>, marcus@nazgul.ch,
 marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, abel.vesa@oss.qualcomm.com, johan@kernel.org,
	konradybcio@kernel.org, kirill@korins.ky
Content-Type: text/plain; charset="UTF-8"
X-PPP-Message-ID: 
 <179642761018.3485067.10620179130113678537@linux3247.grserver.gr>
X-PPP-Vhost: antheas.dev
X-Virus-Scanned: clamav-milter 1.4.7 at linux3247.grserver.gr
X-Virus-Status: Clean

Hi Bjorn,
if it is not too late since I spent time reviewing the series

Reviewed-by: Antheas Kapenekakis <lkml@antheas.dev>

Sorry, I have been busy lately

Best,
Antheas

On Sat, 5 Dec 2026 at 00:37, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 22 Nov 2026 19:43:17 +0100, Maxim Storetvedt wrote:
> > This patch introduces devicetrees to support the hamoa Samsung Galaxy Book4
> > Edge, and includes the X1E80100 14-inch SKU and X1E84100 16-inch SKU.
> >
> > It continues the earlier patch series started by Marcus Glocker, and the
> > previously submitted v8 [1].
> >
> > Supported:
> > - Keyboard
> > - Touchpad
> > - USB C (as init by firmware only)
> > - USB A (on 16 inch)
> > - Display
> > - HDMI
> > - WiFi
> > - Bluetooth
> > - ADSP / CDSP
> > - GPU
> > - UFS
> > - Suspend
> > - Touchscreen
> >
> > [...]
>
> Applied, thanks!
>
> [2/3] firmware: qcom: scm: Allow QSEECOM on the Samsung Galaxy Book4 Edge
>       commit: b1e89add14cb737362e6ad117544495d73d71af1
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>
>

