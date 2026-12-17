Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551013;
	b=x/l/T9dWsb8P04jONLNEq/lC3hg9Xes77kJOMEOYnuX1L8p9d85SkxMyC/gTYdlLERqu
	 T6mKiXHEHbGXf64UGcoeDywEX811CScYmd6+fUWehLub5y6iHi2BtmHMDZzxcVGZLPjxq
	 Lwyfq9MgKU9+VK+Brx0hpdgeoX3r0AG7btN8mig6vhL5XqtqlEhu7SyRK/jPLUZJj9g/0
	 9eS47itpldNjL6Ow2RZL/hTHxAVv9j969xYBtBhkKNAwNnOFs0e0L5optEzja1R1xiW2H
	 3X9iTpbH9cq/pY4g2+Tilw6PgLro+qxj7/4XeaD5im2CK/w/ZQQ95g1Q4G30MHGf65A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
	b=slYjH9N0h3wHOqqUtSdCeXXRb+WxVoxcXJ1L7k+7nwk++h/jyTPFxhVirdaHTepD9Kno
	 RknBixKbEldxj60b/msfV/OzURGyahD3fr0m7s0serdfyI9+o5ZZZlQxHcpXsbJWPRcO0
	 sjmmG9KaRzriBYlOXcyLYC0eLRT92lrpQTLrot8q3AdA4gbMq7sbG7gV84URL8OBx8XrN
	 dhw/vLyk4Cg6MGAwvQ9KLWM86zF4joGBpDRpg0A1YP7gH82OV69cux9pgmBWCnVFOD5m7
	 H8a8lVeIcPSCJA/54k0QRAFig3y/IEa9LCXTZ/KxSNSERmGfwdsyDgL66gUo48bM1aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B903F606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B903F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05bc71e01so7819385ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:43:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551012; cv=none;
        d=google.com; s=arc-20260327;
        b=ir/xkUkD07e03bvsDR5HiIEBBtTfny+qAfZ6OshIjYdmQh62mvZWsG267be1VNOB3P
         mGDSP7nwX4ac1cBNmdvbavFC8PHW6bAp11rgpviaaysHp1ABF9ehOcPcCB9MotlxMoqn
         V3sxTxm4IktZDAsUjAV6+Hw2GBePsctIgAm8IRO5AgrchyDMAfo4+XuEljPNcrjqUCg+
         jSITffg0nhRmHEsyQHCt3ukXlsCWlAOlayVVL2a9MZmd2AoqS0f8GSdvqt62QJidXiYw
         gFNbU/yitRDrPU9Iifp6XCEaEjXZo1ESOldQ7nY/GAWIUadT1LO4XFj9EpP80/OjLJJy
         fEhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        fh=nKsXbsTPzLAd802JhgMFY9g4v6ySDk0MX/W7R3uJA2I=;
        b=TkW8L8n0AARerTguB4O1bK+K30rK6A2EqXD791Q5iA0IXz49De1OdvsjpnZCoRKBk4
         psiPYdJyPXd1vtPxWkzHSZ9/0LBIbNZGIpcVboqAvkUBn4GFh69N4OYak317qLr1zUeQ
         89G2gjDlLshjfkMVIgrgzwcWIJkEc1mnbs5XjFgxL1TBcNKK28GkWXHSGofceZwQwtUD
         bI+sIOZGHleIvz74kQW1vqn2CsypF408VOvXnNzwDf6HdaNJ+4r5+Jk2u1DnbVXXCAce
         TcwCK7sY0pVE3RJHAf5DxwaFBeJvyEAw0P9ENmAh3t2PaHSgFxtkzPcAaKRBJQoaN4Lw
         o4EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551012; x=1798155812; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=hh9OWMaCTiQgsOc6r35UWypGM64Tyyo+p5tOi2MStVGCC9bulBebuS6u1vBjQ3rfRx
         R4CQIUU9ZSo0OpUaL3JgwkZEDjhZ0dYThhlQh30uppADObim/6h9cRDqvHZXmFLV45ka
         Lw0UQRMZS+SzKux1Gg7ukAEP6G5c/zlcgEfJPevRH7hLRpeojW5jBmB8shkF3quHwnCR
         +Obdo0ux9NZ2GLQs7X1nfhm4OjATKcv6+pXWjmxju1ac99KcNI3V9gOjtmyWXpwKr41W
         HBGYCuZf2eGR1rtd3OS8bSUbUnM3Pec+Qu2gjG/GnwCBjJnToHqQ0pbRK14EgErMa7Xk
         iJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551012; x=1798155812;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=zNK7nIJwjH6XBClUH2wvNB9WNkjnexeteC7mw4GPvr0PQ0gllJcOHAl9cb+XqaqHXD
         EQ68S9bm/OTfo416lN4+CcEnebyNpFTogumDShjbnyv3KmAczTXsN41l/imfZmTr8T34
         6VGQhekuYsoTxYNh5NWJxP2Lc1tLV4Cg6CZIeQXdghwVqn0B2q2x1JNQusQ95NnejAm0
         mUONgrP1S7pb6LERScCAxlZsEHg2njgmW+YdF1bhEF7HVwIiBg8uQIBiCOMdmVftSrHD
         DcQrG7jfgknEzk9zAbFNtw8ajKz5v+IFuGMTcmx1xX3PsyrrdTO+uBwVemTyIT2BnqUK
         RPuQ==
X-Forwarded-Encrypted: i=1; AL+hErFdJRMhUmXV7R0vQokRQKHiPUPprsSqHASuG2XzdFwroUXRCPGeNY0CVhtZZ5Bf59G/zNO9+NyPuwP21JE2@vger.kernel.org
X-Gm-Message-State: AB4q+uGemQxhtO9Ij1IVSgyvjkBdZGtb2zvUOU4khfSHwfpb1IfCd3sR
	9bz7AOT1fvFpBxSSU4WbqOJRcGJn4RqxETfE2F8XS61Q/poIf5WMIIW3vVvBZ9gcr9ipEP2tX+h
	i/aia+NLWZjdjwjuj0KkXNxiGh5u62A==
X-Gm-Gg: AZFdTZdpR25H6mBgZua3QBT/AZHzmK45zor5uJB8zMJOpBtXYpdXYXAOcB4K0TIOvVQ
	q5FYBWpVTpfvebxqsSskOinzVLh9Ge9+/K1GIjGPiW10FkMaqgV5D/gA7Q51oGv16oUQfBIpzKF
	wUJphtDwGx1fQMw6WzSEdje7DnZyBtMOmOFsWJ1uBLPq9T7K7C8TmnnIwdtRixu/b9Y4Lpc8M18
	Z6dJGiYmNbXYJE7UGQVkh8CiBe2LNBbnZvy3n8XVeRI+Vtusti7SgSYOHFBqvVM0kTz/tRAjSlr
	wYN3QvxDv6zqKJnZTCkevuOoQAhV6bMWPqwmf998WUH+ve/7lvIgpU6i4rkzmZvkpn6Wj2RFT8/
	fsHscilikOAzQf0Ez86VTkkaLEFr99vHEyzE9yeUyVgBAQBGdg0vP67Kp8A==
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f5488823c7mr29679385ad.5.1797551012043; Thu, 17 Dec 2026
 15:43:32 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com> <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
In-Reply-To: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 18 Dec 2026 01:43:20 +0200
X-Gm-Features: Aa3M54r2aWStGQl4lR3P8pDr07onG-Igy8eNMn3TrKGzNESc8FarOJYHdC6mRBQ
Message-ID: <CAARotkdAyAJVz8MCi7MvGm6Y01Fgew3E8MTqGBHAr3ppVehNRA@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
	Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 15/12/2026 10:39, Konrad Dybcio wrote:
> On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
>> From: Asdlerto Korry <korryasdlerto@gmail.com>
>>
>> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
>> smartphone, which is based on the SM7325 SoC.
>
> [...]
>
>> + /* NFC chip power, switched by TLMM 42 */
>
> Some of these comments are too verbose, e.g. this one we can clearly
> deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
> other part of it

Will drop it in v3, together with the other comments that only
restate the properties.

> [...]
>
>> + /*
>> + * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
>> + * have no headroom left and the touchscreen loses touches.
>> + */
>
> I'm not sure I can parse this

Sorry, badly worded. S1b, S7b and S8b supply several LDOs. If these
SMPS run below the stock voltages, the LDOs they supply have no
dropout headroom and the touchscreen stops reporting touches. That
is why the minimum is set to the stock voltage. v3 will say:

/*
* Keep S1b, S7b and S8b at the stock voltages: below them the
* LDOs they supply lose their dropout headroom and the
* touchscreen stops reporting touches.
*/

> [...]
>
>> +&ipa {
>> + /* the IPA firmware goes to the Samsung IPA GSI PIL region */
>> + memory-region = <&ipa_gsi_mem>;
>
> Please rename the label to ipa_fw_mem and drop this override

Will do: /delete-node/ &ipa_fw_mem and define ipa_fw_mem at
0x8b710000 (0xa000) in the board dts. On this phone the stock
firmware loads the IPA image there, not at 0x8b700000.

> [...]
>
>> +&usb_1 {
>> + dr_mode = "peripheral";
>> + maximum-speed = "high-speed";
>
> Is that a hw limitation? (i.e. no ss/dp altmode even in
> flash mode?)

Yes, it is a hardware limitation: the M52 port is USB 2.0 only,
with no SuperSpeed and no DP alt mode. Samsung's stock DT also sets
maximum-speed = "high-speed" on dwc3, and the stock kernel has no
DisplayPort (CONFIG_SEC_DISPLAYPORT is not set, FSA4480 disabled).
I also tested it: with the QMP combo PHY enabled and the controller
at super-speed, a USB 3.0 stick over OTG still enumerated at
480 Mbps.

Thanks for the review!

Korry
