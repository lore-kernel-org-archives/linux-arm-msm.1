Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425185;
	b=zBudJ33VKrkIONHc3tVT5dZ/DFPftou/KNdJc8svyII3aYG5Iygz9mBxYayTlW1mn7jq
	 9+4KLm3YnHmFGMfq5anQyf/av8L2DJBoejXALV7bR6npC1KW9o1G5Y+6WhSS6m3U18SZe
	 k9YL4ycgIoL4XKqGVVBR8QwSD5QJU0aNHf9W94yMBPYbqx81LzlUrAnfdoAh4rbNAGEtC
	 AzM5/opCqtrLuJJ7g4HDTNafcv3l4HZhKLFM8mDP6rmVsVtSC0ZjluvctXBpUdRrAqWIr
	 WMhfpLE4gR+1cT3gIcNZGYGQMyibtMX1Thyvk311ROqxV5/ExoSz6obY2CMoxp/60zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
	b=MJ6RObNgoeGHIFwkCuuwUXGZOeqUIzAjDZdIiyX43tZcmdXI3AtGxPeY0FHsy3fhXA3g
	 B0TJzZ6CPtYtz6NP4GHfPWH4UPcCYABMfzkOwGX7d8cbXE9hQg0aO9lwNMdG/weIovrez
	 d8xlIljf7OAxaFgVO4M1Fo8Y8CVsXgFXJ+iTNoYjS+jVDQIwP0spRxMnheqqFcpfsBeK2
	 2E8Pzn3Mxe+iNDa9oCUD0NPJLJprNm4UMAjOiLHdYXxHF2R9XHOmYIyK32n0tn/1yZbTx
	 EvNtDhHc7BVtbPGVpRHJ/UTlqbmxTT+5r+qz/S3Hoj59i8MApCfa3kb9pBHQOQO6WiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4282606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 22:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4282606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1148180e87.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 14:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425183; x=1797029983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=cQG1rl9CEpvSN9lEdHMaR1xXyLPifUylqyTuu52nsIcsAB1l6Qr5bA2C6IooguDUD5
         uExrIPS5dUKJiTUxUOQHHPdX+m5awHhOSjQWiimpHfkljWo9p68B+KQsJtPIh5pHk9uB
         Yw0DEe/TxK9po68ac/tVqs2DPoqF/gS+rXw/AMSgIhCQwqtIs9jRkMZrPVKRw19z/kzl
         h4rUZDOkgnWmf91nEReMm10ONPG4yoTGFRe3aO5p0MaSl0Jh4GYPCDGY8xPSQhzpnGsj
         cvNc+llkenBB5o1PJYkLrXF5I85L5PLcqSkJvZiHsRdljVPligQPCn7LL9S75JlRI4if
         0Dng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425183; x=1797029983;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=kgJV4g5iho0xv5AMstQGXYrbTkCnQTcqdVeC4D+p6RliMcgLHP0eTaMecDTtcGlFu3
         e1WsoDgT6Xud0YfNWFNGSXx11PmAWfxBSln8tQsT93Z70RTNrNC73B+qKUy7mkbyqSwh
         u31HmBMrYvVN0LR+pR4qlQhH0WLlzny8zYLN7POI3ptrxuMuKE0TT1LgWkqRoITTy4dy
         kE53T3FaDvDjsHRCSGTjrFQLe2FpZBwzDMRXRp7KEd4jO3EniKoV8vvaOFeCQcmOBlaI
         3j4uYrBZAXXG15etVuCraZUR5t9uziuGPEytNJKaDFQv8TviBBZZrbieeBrgRvrH7MBL
         WFXQ==
X-Forwarded-Encrypted: i=1; AL+hErG6WqjGskry0w8Dv9naKSo8AFQt2x4tgsQ6p1SoM7kxT6o/yw62YHiseWZmUqk7ucb7JmP+MXPsL03MIgzX@vger.kernel.org
X-Gm-Message-State: AB4q+uFCF29B8MAy440Dp7ml0bdmLMjsKlLkVSQ7AuZXwUvA1UlXAY06
	p1Q1/hIMObi9rl+bpXu0hkL52Vmx6L8wPeBWoEbL1tS66dwsSzAXpEB6
X-Gm-Gg: AZFdTZefkive/ec6ggxKjSlahKq8NWiF3SBrRmpMbxNxo4pS9fp9S7pOEBVWakZXXhh
	Qp2XErrEJyo4bLEXdobcsgZZ+Ei2qxH9MWD/QrxznGyg0fgtnUTCq6vyc0eku8UJA8ZrDQPTXVF
	4rzuiimO3q+6rfyNLIA8xP+htk2Tna7lm6zrAAWR06PnBr/cJltx9N+dBvVx7YKvtApPld0HXBz
	+eThtDB98Y+Vdg5Fv1MyXzyjfl2AKp5WlU/hBdcRw/Es4EObaMHX/7HWxkUIE10s542j3rJwKCC
	41AoyAWWrRuGKQYwhvLZFWjWv8kxAIKoCAlR7J4cSTCH9PdCQYEMBElgQ0Czf9qUrGC30AtFUSr
	FdgagwsE9Bx4hBndZliZCueiW6Da/vd5soP/fba8x59q+pyUr5gtG6frqlxUnGMxTbnrseeoai4
	vMj6pzEjES/HHDY6+KTzCI/m35ADLBwXD0+GlrbfJFje2rFUn3e7YegfUwO9xV/wVF6xHQssi2R
	ePlabjTZdmrRwm+komNzkF/2qZ5jLnSsP4cDeLk/Yrf2SKqxR3GNZuXDwFj0o5Dw1KKtMTTsDJj
	U/3FDXcNYT1lP+TSqxvzYwq4w8IpoIhPqbrEEP4kJAj+PEw9h/iez+3FywvNw9AAlVb6f9y7MM/
	FimPYRmn4h3dpXl3gOgyaDrToKcBhuA1HfRgLjpYWOsx85LbviP21HubCb6/J7x1BNcgglB8Cv8
	Ax6Rkl70kcSLjLhfHTbOtSI+Ya8StwYYY=
X-Received: by 2002:a05:6512:3a90:b0:5be:3c86:f24a with SMTP id 2adb3069b0e04-5c38622a1d4mr942981e87.53.1796425182740;
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] power: supply: qcom_smbx: report charger state changes
Date: Sat,  5 Dec 2026 00:59:25 +0200
Message-ID: <20261204225926.630082-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Oct 03, 2026 at 04:45:22PM -0300, Fabricio Akio wrote:
> Nothing notifies consumers when the charging state changes on its own,
> as when a charge completes, so they can keep a stale status.
>
> Request the chg-state-change interrupt when the device tree provides
> it, and notify consumers when it fires.

Tested on a Xiaomi Mi 9 SE (SDM712, PM660) with patches 1-3 on top of
the sdm670-mainline 7.3.7 tree and the phone's device tree, which is not
upstream yet. With the battery full on the charger, the interrupt fired
when the cable was pulled, and again about a second after it was plugged
back in, when the charger went from "Not charging" back to "Full". The
usb-plugin count moved separately.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
