Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593031;
	b=KqwsiyL/vSAj2GEuzpfiYuuBJRtCCsjY5SLe5NV7itIWtbYv9gPaWtMfV2U3VtbPax4q
	 cmb3dddLN8PlkG01AODJuP642mDQBl1hOZhwLsgbLS2aQpRhguYtvoyK539SSA8SAEdjy
	 OiCEOdhX5X68PEt9R1fUQphZXyYAAoDa1ND6AI3oDztMho3TeWnpMyRYtLqecopcHeMkI
	 YsmCqmoWDjRAsEofWi5EBFY4FpwXkvmP0ls8gwFJyZTd5iH5zSuAE28lDngSj5xq2vSqu
	 nt2K3TwcDIh7gSWsRyHFbo/iYK9D7COimmDTpJFtCLEYn2z1lFlJMwPjbAHEmLOpiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rSYlV5HKGneEb6ugDzXwlPS8xEsAWdrnThGfI3XMWK4=;
	b=B8AlcQxTiYiQH7Sim33TVWWKGqpbd2kS3ETaK4asU2u8iUuhggCRlJErSB3QYGR7c1ZB
	 Q+Iv9qARB0QLSrwMPCstVLu6bc3wEeqOp1+UVYKmI5xspUI+Z5ZPg+kBOPD64VzSNk5Zk
	 Hdjl/dzl8dmL6soNiI/yzjmYc0JyDqVNvNjTLQMpIGPsIVpxhvWPKR8XOLW+Uliqkkadl
	 dLCxoDvAUw/v0o3/gxeFaaMngKVEM0+mx3CgFDzcIGDn6ttBoOaRPAukZuJ4ewn/BVSDA
	 tLzbD3/APQP1bREoDf1eBAvtXRjPDr0e0G5loHT6DJi8Zt5LYjIRs+i8/24QO3+hDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sPwvNMOf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7950E606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7950E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sPwvNMOf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1304554f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797593029; x=1798197829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSYlV5HKGneEb6ugDzXwlPS8xEsAWdrnThGfI3XMWK4=;
        b=sPwvNMOfmDYJDg+QU61qUBJg9JEIri21IkCfbNzUT6wmAD5k3n5ePeGW8ip1XFq0hg
         PTVkaWPzVk1odDGjMF+K4KNHdXbxgTs5/X5FtMui6spq3JJa6NMw6JNfFgrmFge8XVK9
         wxpecpgsLd1Zt8n7ZAPPXGLKtFoVxXX04AskEuXFYOPMxMplrjsjUuyUmOtACc//g+B+
         2xw0JVLHafKTSbTkAS6cBQ6ck6EJqzjH7fE2HG2OIEQAIhAod47KR7LWA9vb55GgK1D9
         296UO3c5m+Jp7vfTZ+nshD78me/CVnC9agmg2W48G6z0LjW6zLpBPuPXW/ibR5yJtuEF
         JU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593029; x=1798197829;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSYlV5HKGneEb6ugDzXwlPS8xEsAWdrnThGfI3XMWK4=;
        b=WJPhKdhZB/16jR89FQF8AXWrwoZ7K42GlHAHn7Kg1rOKVCGtUWz27WpYwQOahA9WZz
         SnuAhdW6D/gPWib/vrG5l5GO1jjoP1CXjaYy4dqiAy1c93fmAc5nd65jl+vMLO76O+Wx
         F60ZZnH8w9/RnFt/89ONWx3R3SaJSt3h8vB+4apIHFqMQb8kThiyDGURA6+uJYCA7ioK
         oHcwFQ4qEtsB9eWg9XaQnLg513/VoXtx6H48Mugvm6glLIVNK4nx6Giu+YeHFzaEB751
         AmrfGo2ueIipOkkyIXOBQI6hdRc5vUpImRM4Brv+vA/ov+BXB4/TuojvlKoWKAVe9Gzd
         ih6g==
X-Forwarded-Encrypted: i=1; AL+hErGNoAc3nltyemPDpr7oeeLt8jShy90fpIqdSyUlqKrkSWRGq6JLTD97EfzN4rQ5w/ZHzwjHzUlkaIwzOTab@vger.kernel.org
X-Gm-Message-State: AB4q+uFzlK2vB3JV/44ufS48R8e2U7vi/E1V0CK80/5tQUqky6LTprxf
	nwJU7JIZRPo6S7P2bSLHNZS/irsu003BAK1YRKRsAUw/meV57y0mvF/6KOSVdqpHjr8=
X-Gm-Gg: AZFdTZdF5R9tck/0+tPt3eP+i3K4gBVTvKQ0G0P1MEU0hE/p+6j7k6daVcVVp/HMyGU
	Lzz0fNVyMuhOsGqfBVidYocpj9b1khBW0NpQ2k1SHzXBq8lu2Bk3Pv7cA5YRRUCuKk4lgUjUCKf
	GrYKfUgAxlyqP5qGv73/jtAPpI2IWQBPwgEXa8oJPiGHdBUspiIHPRCbRgwVfUUkRDQpn3rl4Zb
	HDK2hlXPH60PJDHzEVgVM7ag2nqiYI+3S+TVzRHF1bxOHKC/cLTBXWVFXBAjUg0qxZfOdJ8Vo4A
	H1BlvwVebKKvzvRjEKUxJQr6uCDUw3kQr6SkTdPT+0GOen794FiqW1bUEMqnZippsmtomC20o1h
	5s2xulQD6HikRINKIUjl21XUXKyH+S8gdXaoKDP69Xt4P2wyu0VpgETCo6h/qq9AKkRpRefF4Fj
	RbFATCm+OnKsrStP9jrXSW694SkqrgY+FkhKHUGBqevLrjopGnYHzl03XLdaKQWL1u2m7ro6m6z
	TO4V8y8q74pAK/fpNv0IyOEmAq+eKB1cdMssuUPt1Yc+kqQy5s4zoKoPY0P5D9XVZTJajiv9/Py
	Am6ra2z/KcwkQcYe1fXDxmS/nUEdF4gUk8FjFV+PJxchCUvfXUKRnZwdebwrdj2M9dIzhAeedvD
	ug7t/iio=
X-Received: by 2002:a5d:5947:0:b0:4ed:781b:6596 with SMTP id ffacd0b85a97d-4ed781b670bmr2049125f8f.34.1797593028860;
        Fri, 18 Dec 2026 03:23:48 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14264776f8f.3.2026.12.18.03.23.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:23:47 -0800 (PST)
Message-ID: <7b8b55ab-2e62-40fb-b838-47783a91ce26@linaro.org>
Date: Fri, 18 Dec 2026 11:23:40 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/1] media: qcom: camss: csid: unwind the power-on path
 with one error label
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, loic.poulain@oss.qualcomm.com,
 vladimir.zapolskiy@linaro.org, vijay.tumati@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 04:23, Qianhui Xu wrote:
> csid_set_power() repeats the same cleanup sequence in every error branch
> and gets it wrong in the first one: when pm_runtime_resume_and_get()
> fails, the parent device reference taken by parent_dev_ops->get() is
> never dropped, so a failing power-on leaks it and the matching VFE stays
> powered.
> 
> Replace the four open-coded unwind blocks with gotos to a shared label
> chain and route the pm_runtime failure through the parent put as well.
> No functional change on the success path.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
https://gitlab.freedesktop.org/linux-media/users/bodonoghue/-/tree/camss-next

128 camss-next % git diff
diff --cc drivers/media/platform/qcom/camss/camss-csid.c
index 123c097ee54bf,592c1dfc97775..0000000000000
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@@ -696,20 -696,20 +696,36 @@@ static int csid_set_power(struct v4l2_s

                 ret = pm_runtime_resume_and_get(dev);
                 if (ret < 0)
++<<<<<<< HEAD
  +                      goto err_parent_put;
++=======
+                       goto put_parent;
++>>>>>>> media: qcom: camss: csid: unwind the power-on path with one 
error label

                 ret = regulator_bulk_enable(csid->num_supplies,
                                             csid->supplies);
                 if (ret < 0)
++<<<<<<< HEAD
  +                      goto err_pm_put;
  +
  +              ret = csid_set_clock_rates(csid);
  +              if (ret < 0)
  +                      goto err_regulators_disable;
  +
  +              ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
  +              if (ret < 0)
  +                      goto err_regulators_disable;
++=======
+                       goto put_pm;
+
+               ret = csid_set_clock_rates(csid);
+               if (ret < 0)
+                       goto disable_regulators;
+
+               ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
+               if (ret < 0)
+                       goto disable_regulators;
++>>>>>>> media: qcom: camss: csid: unwind the power-on path with one 
error label

                 csid->phy.need_vc_update = true;

@@@ -717,7 -717,7 +733,11 @@@

                 ret = csid->res->hw_ops->reset(csid);
                 if (ret < 0)
++<<<<<<< HEAD
  +                      goto err_reset;
++=======
+                       goto disable_clocks;
++>>>>>>> media: qcom: camss: csid: unwind the power-on path with one 
error label

                 csid->res->hw_ops->hw_version(csid);
         } else {
@@@ -726,22 -726,21 +746,33 @@@
                 regulator_bulk_disable(csid->num_supplies,
                                        csid->supplies);
                 pm_runtime_put_sync(dev);
  -              csid->res->parent_dev_ops->put(camss, csid->id);
  +              csid->res->parent_dev_ops->put(camss, csid_index(csid));
         }

  +      return 0;
  +
  +err_reset:
  +      disable_irq(csid->irq);
  +      camss_disable_clocks(csid->nclocks, csid->clock);
  +err_regulators_disable:
  +      regulator_bulk_disable(csid->num_supplies, csid->supplies);
  +err_pm_put:
  +      pm_runtime_put_sync(dev);
  +err_parent_put:
  +      csid->res->parent_dev_ops->put(camss, csid_index(csid));
  +
         return ret;
+
+ disable_clocks:
+       disable_irq(csid->irq);
+       camss_disable_clocks(csid->nclocks, csid->clock);
+ disable_regulators:
+       regulator_bulk_disable(csid->num_supplies, csid->supplies);
+ put_pm:
+       pm_runtime_put_sync(dev);
+ put_parent:
+       csid->res->parent_dev_ops->put(camss, csid->id);
+       return ret;
   }


0 camss-next % git show e7c03fedf123a
commit e7c03fedf123a1c36d3bf031cfdac5f5442f9d85
Author: Robert Ijtsma <robertijtsma@gmail.com>
Date:   Tue Nov 24 00:43:55 2026 +0100

     media: qcom: camss: csid: release parent device on power-on failure

     csid_set_power() acquires a reference on the parent device via
     parent_dev_ops->get() before resuming runtime PM, enabling regulators
     and clocks, and resetting the CSID hardware. If any of these subsequent
     steps fail, the function returns without calling parent_dev_ops->put(),
     leaking the parent VFE power reference.

     Consolidate the power-on error paths using goto labels and release the
     parent device reference on all failure paths.

     Fixes: c5af8db84c01 ("media: camss: Do vfe_get/vfe_put for csid on 
sm8250")
     Cc: stable@vger.kernel.org
     Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
     Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
     Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
     Signed-off-by: Bryan O'Donoghue <bod@kernel.org>

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c 
b/drivers/media/platform/qcom/camss/camss-csid.c
index a00791b00feb7..eaaf5e9d1d01e 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -682,7 +682,7 @@ static int csid_set_power(struct v4l2_subdev *sd, 
int on)
         struct csid_device *csid = v4l2_get_subdevdata(sd);
         struct camss *camss = csid->camss;
         struct device *dev = camss->dev;
-       int ret = 0;
+       int ret;

         if (on) {
                 /*
@@ -696,44 +696,28 @@ static int csid_set_power(struct v4l2_subdev *sd, 
int on)

                 ret = pm_runtime_resume_and_get(dev);
                 if (ret < 0)
-                       return ret;
+                       goto err_parent_put;

---
bod

