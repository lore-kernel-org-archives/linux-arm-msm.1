Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180822;
	b=0HNmt/5j4pP5y/grx/v4QsXSCLeTxmlLVMPvO2DN75ZFGcMliK4LgOVIYq8y4KM5Vr4s
	 u5NTmqoCN8IuqPE2A5iy14t/ne8TbdXGvLtto/GkWsUhbJDIPTA/ogKN5Re1JPwcemnfk
	 YNZyiUG9j/Dz4eviZdszrjzQnFAdhW8hrQCv4tFqRoAEqSm+afNDs7SlpWwETE7ymA6IU
	 cO7PdSVo2a6c0NOjeGaNXj06opMrD/TITVk3VWqG8AzvLjigeZrLWfI5gTxkN1m7n1kD2
	 afEV3GdcEn66NXJLcHF39418DzypXWHjdBMDBeK9mV27GKAoKoLQ/7RqrqVGzhkNn3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
	b=iCLk5OOcAEaipu/NZAwN5jzX+PB25efF9XY2NVqSIKLFTxPBRU8mqKsNStue2Rahj7+D
	 RWGxFK3MMRaThGxlZ78jQ01toZmVPhXePaZAqCzqZEk+nyrRcFZ6n2ShxY26qr29EDQzr
	 J7gUxOa5pas7PMa7IQyk739NUpmxfAFeuDT1RR6zfIJMQdoSzobNZ2xPLGJTcrcPZdXwl
	 uqSbtGh68CnJgTF/PqdU9du3/30GXeEuvCXM9c+f9YoGNEMK77hNQgiC/A1pr4lb7Di4s
	 4o4oKl07nZGVhjFPT0aVjog/rm5AYPobjzdCN5bDaAwKv6OwyG8jLcAN77PmcdO55ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAB0606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 16:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAB0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25205665e9.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180820; x=1797785620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=UolQz6y09IEPen/QztUjc89JRY2uJGv2dLvJLZ1JqmCNfcTlA7Z2sSiOj7JDc3AFFT
         ir4/TYCgm1jCvE6JfbmSshlNzIWZ+shUkoRTjH2VdYCxJp/t8fmmOMx5Tc6MTxo4+o7s
         mLVULkwMj9mNdGU6Y2OujOHemiwzFnCUX32O7oxJicS9eEuwDfvREkj/TP+MIU1qxskY
         R+QxQngBcmaP595oKIk0KFrwbbJuCf34E0ILJf6Cl8Z0MwlewkSnBs0POM9mmrhUVmgb
         r3n/UU6Wp1tBJ3SeHnN2Li/wTHwI5XIg5MtHply+cBUptlwTJveITdra7nFL7HKdxGga
         RYfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180820; x=1797785620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=NWM6Gf9G0EK1iKB2sadcYmgTua7hkmiQi5pKYsq2uveciseoxwdBAzO/mmPjhBli/e
         Fr0F5Mg+7C9GACrOX+PbfeNR+viz8bVySNCraOzRPRrO2ATDolmY09aGzj5mRGZvA5wI
         unl5H5LMb8q9SVFVQiYjguX2KVVUCa5bxCMIy45F545DzpSbFgAg6ZTSJxXmuAmrQqGi
         1BOCcwfMV2qxCPZNI7PBOStKDK0i+JTIO4+S0EZMGDjZDB+ikzmLCMi4Km/3A+ZwCbgl
         owjEaSvFHkme9zuM1399ir1manH96m8Lwmvk4KXolHGIIwxDQPcW0KDHNr8t6MLtiQlh
         tbTA==
X-Forwarded-Encrypted: i=1; AL+hErFWvhFxsE2WpTfWRT95FLdK3c/3ZFDzSNFuAIfjhL0gfyTUJm9zC3KdQXRVbzN4KCPsBc+VTtotGKfzw7Kp@vger.kernel.org
X-Gm-Message-State: APuU4Z9IOn8rO7TGEy4dDiltJygHKhKlEoG+vpThAknZw6a/kSAOwDv4
	lF2cvh6yK3ww2enbQp4EjGRA9FoeIZmVvCB3wCmqwtIImwcqOAybh7xs
X-Gm-Gg: AZFdTZdCl4eJdkuFKKQ3WKjPO2xlvHCa2Sin/ToXbeqnScEeBglup1uymfisJZtj+Uj
	cWCU35GHw+7YHs6oczkCV2IOVNbFsn0p5D4HkVRSlWHCsZqiWrBLfwsfYLsAswbmj/Yu0nim42M
	w49Xvc/BNJMtCJQSPV6hE61JLIgLmew6Q+5+1kNvuKH3N9cxhvij6SNUbC44191pkGc9PVjjqU/
	gakVNlceXbr2nJzQb2tRTL2BXO5jrnOL7JDXlOYplRLLChgddORiollVwuczgLNnveIdljII6yf
	45qNWMJSAuMcMOMzV7jd3iucbU6QK3IdhpoXUevm0HomDpgQ+GR+BUxUV46/JLAMoRj3ZJQIR+k
	RKquf43p/xupirPHOAzfFkW06tRtiig0FoXN22hoX9ApAh1vUwsrU1xo4m7hFPQa3LNZgOQSWQI
	2RuI95XkTN6usv+LLklOem8C4if3bkviFG6E3JA1szrtZnVTfdkIFRo16gaFNS+DR0JEFj5UEXx
	4JZp5xYbA9gd0jPQT9UOL5XS6psxYyLeSHsSdfnla53F9Q9RugUHqM7wyYoE1HvftJiLFNiQkxL
	O9rsrxvPmmpAYb9mJtZJtfSSkylNraErnYQzbqLpqq+hcihk676eXhPvd5jPtVOgpVGpsRBzjw=
	=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr73016145e9.35.1797180820274;
        Sun, 13 Dec 2026 08:53:40 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm197100865e9.0.2026.12.13.08.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:53:39 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 13 Dec 2026 18:53:30 +0200
Message-ID: <20261213165330.1850-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <ax31mmrJkgbiZXJL@saturn>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-8-tvlad744@gmail.com> <ax31mmrJkgbiZXJL@saturn>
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

Hi Sebastian,

On Sun, 13 Dec 2026 02:40:15 +0100, Sebastian Reichel wrote:
> On Fri, Dec 11, 2026 at 06:16:08PM +0200, Vladyslav Tymoshchuk wrote:
>> Do not do this for the SC8280XP and X1E80100 variants, as their
>> firmware sends no notification when a charger changes.
>
> Is that verified/confirmed or just an assumption?

Not verified on hardware, I have no SC8280XP or X1E80100. I took it
from commit 87fd20da8ca8 ("power: supply: qcom_battmgr: Notify charger
supplies of online changes"), which says the firmware sends no
notification for the charger supplies when the charging source
changes. That was tested on X1E80100 (Surface Pro 11) only, so for
SC8280XP there is nothing behind it.

I don't think the check is needed: the filter only matches the USB and
wireless property notifications, so on firmware that does not send
them it never triggers, and on firmware that does, it works as on the
other variants. Wakeup stays disabled by default on all of them.
Unless someone with SC8280XP or X1E80100 hardware sees a reason to
keep it, I will drop the variant check and this paragraph in v4.

Thanks,
Vladyslav
