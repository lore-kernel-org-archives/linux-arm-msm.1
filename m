Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348864;
	b=T0xVEFWVeIeoe3NEr2ZwixjXW88IT0Y9C96Pb6k1U1khhWs5PuCaXAMPBu2qK86q8QIh
	 QRd/7C1zdpjZ/mR1FB4P+cw/OsLmYZAA1xnY//W3S7iAap9zoJyRw2rPjGENeTV1W9S7t
	 0Iils1xoZeeyn9Ui475yv69ZH/O6igSYQ0bl7nJ2F7DU7nJ5nGb0Ob+KiYVXk9/6tJSxN
	 csLxOlPZyqZxzUFnlzY+wfgnSGdp1cO9Fezkqgn3JAhJV4jn/1DDuPPAuMtxny0wUCSbY
	 6Zjd2lnI8HeG4jKQygXdsTVMe/wf/KSGwKIkKx1hjVkNYFxZ/lsiD5Jw38Wgps4kwcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
	b=Aj8eKm41k9YFvunfkE0T6v1uV0H78Xxgd4a9bX5nxzUVNnf7U+xNCOwI9LNSz3VMH/n6
	 sZsdJXWfMV+YvGsDq8+X/m8Dp0f4oKIrm5WcDe7lQyOeVArnSinBOO9SZEUlDcmnAUXg8
	 0wAxqnIf4UR3tQ1FwfYgqQjyAIqIX33pWHGNPbnprZM+C3Npv7Q3O68Df+NaG+bkgjSFe
	 otp4JUMFhl1hg3ahxVe6Epf1tmFuRGoRG7sKLAM4whxttvFfaUfuQXjbZzXf7pefGAhXO
	 sVRynt18mcTDVfuSocqJ9XKIkCnNOwvmAomcvhJ2fz0R3NqBd6WO+5sKDDH5cSf9UAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B70606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 01:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B70606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91c6c1e082bso30184396d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 17:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348863; x=1796953663; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=qH6X7AYkzTfK7EOEljvmRCy6qMP6xL9Y4od0x1V5ja1XbH+21JiYvw7O7gbOq5Lif8
         HT9bal/fKvih6ZJX5vUcd5TpIxfyjcr0a6hDmnxNMZByyy6wQcW/SzAuU4dQfqQzEia0
         XENGQRkifGSsvIBFQrwYYWKnQZpfk8GMe4UwOQFumeZvYDbNTYljGcecBHKq70oVhond
         QKhki1NqEqGvmtxW6K25rT8vSAm4dlIoD/0GjUX/7qWACwHq6v345Zpc+lmqkuxQP77k
         1m9FlREkyhpXiPRTtTP7WO3MY4fEjpVGWjF6U0RDXKF2jRBt2N2o6tMik1ojsLbW8EtF
         pomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348863; x=1796953663;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=spmXM+PN1Xz2xUSOyRIlrYhSZOSbURRSaf+KQFGOYbGOcUuOlQKyuUMB2clRg5CM1C
         rVcG6F5XlrELWIUFlhE3BrrDygaEt+HbSqDPcfsOt5+kOA10F2P1+gLnOi5kvGWx75go
         YlPfuDGSj9zPxj7Li+jLG+W1hiiLYrW5laRBbqSOsVgYTMiwANaBYkuXF7z1uQAKc1F1
         40zsM9VeXVBah89QTGFiXX0r7EsGNKlmV1zbCGIUmMpU/OOVjh+FSeJv/f9fAXGiHEVi
         dt2J5qH9kB2XbYYZ82YxnuHBCmgLhXeOnFpqOfYkvjTAYfwnuybsVnIKToZFFYb1zgHC
         Rz8A==
X-Gm-Message-State: APuU4Z9vJaQkwW4t2Rx1LjMErGz28Ac0zpPPGx9xiHh6jlvEPgJKYO8h
	a5LSU8NeeCui/rYauI6Wr2AHi4tg0/x+84EKe75jD1qhQyA0R7DMSUzrxg8GZxi0sVwdMkowwek
	09ZJBVreDqA==
X-Received: from qtcpa22-n1.prod.google.com ([2002:a05:622a:e2d6:10b0:536:52e6:fd86])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e18:b0:55b:8787:dc2e
 with SMTP id d75a77b69052e-55e38d7e896mr7068521cf.33.1796348862944; Thu, 03
 Dec 2026 17:47:42 -0800 (PST)
Date: Thu, 03 Dec 2026 20:47:42 -0500
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
Message-ID: <willemb.116a9b9179e16@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: ipa: add Qualcomm SC8180X (IPA v4.1) support
From: willemb@google.com
To: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Robert Ijtsma <robertijtsma@gmail.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Robert Ijtsma via B4 Relay wrote:
> Add Devicetree binding documentation, IPA v4.1 register definitions, and
> SC8180X configuration data for the Qualcomm IP Accelerator v4.1 present
> on the SC8180X SoC.

> Register layouts, resource group limits, and shared/IMEM regions were
> cross-referenced against the downstream Qualcomm msm-4.14 poipu/sm8150
> IPA v4.1 driver and SC8180X devicetree definitions. The corresponding
> sc8180x.dtsi node will be submitted separately via the Qualcomm SoC
> tree.

> Tested end-to-end on Microsoft Surface Pro X SQ2 (SC8180X) with the
> integrated Snapdragon X24 LTE modem over rmnet_ipa0 (QMAP / MAPv4).

> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Changes in v2:
> - Drop deprecated imem_addr/imem_size from SC8180X ipa_mem_data so the
>    IPA IMEM slice is obtained from devicetree (Konrad Dybcio).
> - Omit v4.2+ SSPND_PA_NO_START_STATE and v4.2-only SSPND_PA_NO_BQ_STATE
>    from ipa_regs_v4_1 IPA_TX_CFG field masks.
> - Set IPA_ENDPOINT_AP_COMMAND_TX .tre_count = 256 to match .event_count,
>    omit unreferenced modem endpoints (MODEM_COMMAND_TX and MODEM_LAN_RX),
>    index ipa_resource_src/dst using IPA_RESOURCE_TYPE_* and
>    IPA_RSRC_GROUP_* enums, and express .backward_compat with BIT(BCR_*)
>    flags.
> - Pick up Krzysztof Kozlowski's Reviewed-by on patch 1/3.
> - Link to v1:  
> https://patch.msgid.link/20261125-qcom-ipa-sc8180x-v1-0-48a889acbe6b@gmail.com

IPA maintainers PTAL
